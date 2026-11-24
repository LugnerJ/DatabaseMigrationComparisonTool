DROP VIEW IF EXISTS public.customer_account_summary;
DROP VIEW IF EXISTS public.order_revenue_summary;
DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.payment_transaction;
DROP TABLE IF EXISTS public.shipment_item;
DROP TABLE IF EXISTS public.shipment;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.sales_order;
DROP TABLE IF EXISTS public.product_tag;
DROP TABLE IF EXISTS public.tag;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer_account;
DROP TABLE IF EXISTS public.address;
DROP TABLE IF EXISTS public.employee;
DROP TABLE IF EXISTS public.department;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS application_admin;

CREATE ROLE application_admin NOLOGIN;
CREATE ROLE application_writer NOLOGIN;
CREATE ROLE application_reader NOLOGIN;

CREATE USER reporting_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

GRANT application_reader TO reporting_user;

CREATE TABLE public.department (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(30) NOT NULL UNIQUE,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    budget_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT department_budget_nonnegative CHECK (budget_amount >= 0),
    CONSTRAINT department_code_not_blank CHECK (length(btrim(department_code)) > 0),
    CONSTRAINT department_name_not_blank CHECK (length(btrim(department_name)) > 0)
);

CREATE TABLE public.employee (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES public.department(department_id),
    employee_number VARCHAR(40) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    job_title VARCHAR(150) NOT NULL,
    annual_salary NUMERIC(14,2) NOT NULL DEFAULT 0,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employee_salary_nonnegative CHECK (annual_salary >= 0),
    CONSTRAINT employee_dates_valid CHECK (
        termination_date IS NULL OR termination_date >= hire_date
    ),
    CONSTRAINT employee_name_valid CHECK (
        length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0
    )
);

CREATE TABLE public.address (
    address_id BIGSERIAL PRIMARY KEY,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    latitude NUMERIC(9,6),
    longitude NUMERIC(9,6),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_country_code_valid CHECK (
        country_code = upper(country_code) AND length(country_code) = 2
    ),
    CONSTRAINT address_coordinates_valid CHECK (
        (latitude IS NULL AND longitude IS NULL)
        OR
        (latitude BETWEEN -90 AND 90 AND longitude BETWEEN -180 AND 180)
    )
);

CREATE TABLE public.customer_account (
    customer_id BIGSERIAL PRIMARY KEY,
    primary_address_id BIGINT REFERENCES public.address(address_id),
    account_number VARCHAR(50) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(100),
    contact_last_name VARCHAR(100),
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    tax_identifier VARCHAR(80),
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_valid CHECK (
        customer_status IN ('active', 'inactive', 'suspended', 'prospect')
    ),
    CONSTRAINT customer_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customer_currency_valid CHECK (length(preferred_currency) = 3),
    CONSTRAINT customer_legal_name_not_blank CHECK (length(btrim(legal_name)) > 0)
);

CREATE TABLE public.customer_address (
    customer_id BIGINT NOT NULL REFERENCES public.customer_account(customer_id),
    address_id BIGINT NOT NULL REFERENCES public.address(address_id),
    address_type VARCHAR(30) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    effective_from DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id, address_id, address_type),
    CONSTRAINT customer_address_type_valid CHECK (
        address_type IN ('billing', 'shipping', 'office', 'mailing')
    ),
    CONSTRAINT customer_address_dates_valid CHECK (
        effective_to IS NULL OR effective_to >= effective_from
    )
);

CREATE TABLE public.product (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    inventory_quantity NUMERIC(14,3) NOT NULL DEFAULT 0,
    reorder_level NUMERIC(14,3) NOT NULL DEFAULT 0,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_prices_nonnegative CHECK (
        unit_price >= 0 AND cost_price >= 0
    ),
    CONSTRAINT product_tax_rate_valid CHECK (
        tax_rate >= 0 AND tax_rate <= 1
    ),
    CONSTRAINT product_inventory_nonnegative CHECK (
        inventory_quantity >= 0 AND reorder_level >= 0
    )
);

CREATE TABLE public.tag (
    tag_id BIGSERIAL PRIMARY KEY,
    tag_name VARCHAR(100) NOT NULL UNIQUE,
    tag_description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tag_name_not_blank CHECK (length(btrim(tag_name)) > 0)
);

CREATE TABLE public.product_tag (
    product_id BIGINT NOT NULL REFERENCES public.product(product_id),
    tag_id BIGINT NOT NULL REFERENCES public.tag(tag_id),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by BIGINT REFERENCES public.employee(employee_id),
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE public.sales_order (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES public.customer_account(customer_id),
    sales_employee_id BIGINT REFERENCES public.employee(employee_id),
    order_number VARCHAR(60) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    order_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date DATE,
    shipped_date DATE,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_status_valid CHECK (
        order_status IN ('pending', 'approved', 'processing', 'shipped', 'completed', 'cancelled')
    ),
    CONSTRAINT sales_order_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT sales_order_dates_valid CHECK (
        required_date IS NULL OR required_date >= order_date::DATE
    )
);

CREATE TABLE public.order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.sales_order(order_id),
    product_id BIGINT NOT NULL REFERENCES public.product(product_id),
    line_number INTEGER NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_discount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_tax NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, line_number),
    CONSTRAINT order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_item_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_item_rates_valid CHECK (
        discount_rate >= 0 AND discount_rate <= 1
        AND tax_rate >= 0 AND tax_rate <= 1
    ),
    CONSTRAINT order_item_amounts_nonnegative CHECK (
        line_subtotal >= 0
        AND line_discount >= 0
        AND line_tax >= 0
        AND line_total >= 0
    )
);

CREATE TABLE public.shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.sales_order(order_id),
    shipment_number VARCHAR(60) NOT NULL UNIQUE,
    carrier_name VARCHAR(120),
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'created',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipping_address_id BIGINT REFERENCES public.address(address_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_valid CHECK (
        shipment_status IN ('created', 'packed', 'in_transit', 'delivered', 'returned', 'cancelled')
    ),
    CONSTRAINT shipment_dates_valid CHECK (
        delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at
    )
);

CREATE TABLE public.shipment_item (
    shipment_id BIGINT NOT NULL REFERENCES public.shipment(shipment_id),
    order_item_id BIGINT NOT NULL REFERENCES public.order_item(order_item_id),
    shipped_quantity NUMERIC(14,3) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_item_quantity_positive CHECK (shipped_quantity > 0)
);

CREATE TABLE public.payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.sales_order(order_id),
    customer_id BIGINT NOT NULL REFERENCES public.customer_account(customer_id),
    payment_reference VARCHAR(100) NOT NULL UNIQUE,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    transaction_amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    provider_response TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_method_valid CHECK (
        payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')
    ),
    CONSTRAINT payment_status_valid CHECK (
        payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')
    ),
    CONSTRAINT payment_amount_positive CHECK (transaction_amount > 0)
);

CREATE TABLE public.audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_employee_id BIGINT REFERENCES public.employee(employee_id),
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(120) NOT NULL,
    operation_name VARCHAR(30) NOT NULL,
    previous_values JSON,
    new_values JSON,
    source_application VARCHAR(120),
    CONSTRAINT audit_operation_valid CHECK (
        operation_name IN ('insert', 'update', 'delete', 'login', 'logout', 'export')
    )
);

CREATE INDEX idx_employee_department
    ON public.employee (department_id);

CREATE INDEX idx_customer_status
    ON public.customer_account (customer_status);

CREATE INDEX idx_customer_address_customer
    ON public.customer_address (customer_id);

CREATE INDEX idx_product_active_name
    ON public.product (active_flag, product_name);

CREATE INDEX idx_sales_order_customer_date
    ON public.sales_order (customer_id, order_date DESC);

CREATE INDEX idx_sales_order_status_date
    ON public.sales_order (order_status, order_date DESC);

CREATE INDEX idx_order_item_product
    ON public.order_item (product_id);

CREATE INDEX idx_shipment_order
    ON public.shipment (order_id);

CREATE INDEX idx_payment_order_status
    ON public.payment_transaction (order_id, payment_status);

CREATE INDEX idx_audit_entity_timestamp
    ON public.audit_event (entity_name, entity_identifier, event_timestamp DESC);

CREATE VIEW public.customer_account_summary AS
SELECT
    c.customer_id,
    c.account_number,
    c.legal_name,
    c.customer_status,
    c.email_address,
    c.preferred_currency,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(
        CASE
            WHEN o.order_status IN ('approved', 'processing', 'shipped', 'completed')
            THEN o.total_amount
            ELSE 0
        END
    ), 0)::NUMERIC(14,2) AS completed_order_value,
    COALESCE(MAX(o.order_date), c.created_at) AS last_order_timestamp,
    CASE
        WHEN c.customer_status = 'suspended' THEN 'attention_required'
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'new_customer'
        WHEN COALESCE(SUM(o.total_amount), 0) >= c.credit_limit
             AND c.credit_limit > 0 THEN 'credit_review'
        ELSE 'normal'
    END AS account_attention_status
FROM public.customer_account AS c
LEFT JOIN public.sales_order AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_number,
    c.legal_name,
    c.customer_status,
    c.email_address,
    c.preferred_currency,
    c.credit_limit,
    c.created_at;

CREATE VIEW public.order_revenue_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.order_date,
    o.order_status,
    c.account_number,
    c.legal_name,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0)::NUMERIC(14,3) AS total_units,
    COALESCE(SUM(oi.line_subtotal), 0)::NUMERIC(14,2) AS calculated_subtotal,
    COALESCE(SUM(oi.line_discount), 0)::NUMERIC(14,2) AS calculated_discount,
    COALESCE(SUM(oi.line_tax), 0)::NUMERIC(14,2) AS calculated_tax,
    o.shipping_amount,
    o.total_amount,
    CASE
        WHEN o.total_amount = 0 THEN 0::NUMERIC(7,4)
        ELSE ROUND(
            (
                COALESCE(SUM(oi.line_discount), 0)
                / NULLIF(o.total_amount, 0)
            )::NUMERIC,
            4
        )
    END AS discount_to_revenue_ratio,
    CASE
        WHEN o.order_status = 'cancelled' THEN 'excluded'
        WHEN o.order_status IN ('completed', 'shipped') THEN 'recognized'
        ELSE 'deferred'
    END AS revenue_recognition_state
FROM public.sales_order AS o
INNER JOIN public.customer_account AS c
    ON c.customer_id = o.customer_id
LEFT JOIN public.order_item AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.order_date,
    o.order_status,
    c.account_number,
    c.legal_name,
    o.shipping_amount,
    o.total_amount;

GRANT USAGE ON SCHEMA public TO application_admin;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO application_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO application_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    public.customer_account,
    public.customer_address,
    public.address,
    public.product,
    public.product_tag,
    public.tag,
    public.sales_order,
    public.order_item,
    public.shipment,
    public.shipment_item,
    public.payment_transaction,
    public.audit_event
TO application_writer;

GRANT SELECT, INSERT, UPDATE ON
    public.employee,
    public.department
TO application_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_writer;

GRANT SELECT ON
    public.department,
    public.employee,
    public.address,
    public.customer_account,
    public.customer_address,
    public.product,
    public.tag,
    public.product_tag,
    public.sales_order,
    public.order_item,
    public.shipment,
    public.shipment_item,
    public.payment_transaction,
    public.audit_event,
    public.customer_account_summary,
    public.order_revenue_summary
TO application_reader;

GRANT SELECT ON
    public.customer_account_summary,
    public.order_revenue_summary
TO reporting_user;

GRANT application_writer TO application_admin;
GRANT application_reader TO application_writer;