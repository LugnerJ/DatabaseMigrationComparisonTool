DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.invoice_line;
DROP TABLE IF EXISTS public.invoice;
DROP TABLE IF EXISTS public.payment;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.category;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer;
DROP TABLE IF EXISTS public.employee;
DROP TABLE IF EXISTS public.department;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;
DROP ROLE IF EXISTS migration_service;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_reporting NOLOGIN;

CREATE USER migration_service
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

GRANT app_owner TO migration_service;

CREATE TABLE public.department (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(30) NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    description TEXT,
    annual_budget NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT department_code_unique UNIQUE (department_code),
    CONSTRAINT department_name_unique UNIQUE (department_name),
    CONSTRAINT department_budget_nonnegative CHECK (annual_budget >= 0)
);

CREATE TABLE public.employee (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL,
    employee_number VARCHAR(40) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL,
    job_title VARCHAR(160) NOT NULL,
    salary NUMERIC(14, 2) NOT NULL,
    hired_on DATE NOT NULL,
    terminated_on DATE,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employee_department_fk
        FOREIGN KEY (department_id)
        REFERENCES public.department (department_id),
    CONSTRAINT employee_number_unique UNIQUE (employee_number),
    CONSTRAINT employee_email_unique UNIQUE (email),
    CONSTRAINT employee_salary_positive CHECK (salary > 0),
    CONSTRAINT employee_dates_valid CHECK (
        terminated_on IS NULL
        OR terminated_on >= hired_on
    )
);

CREATE TABLE public.customer (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(40) NOT NULL,
    legal_name VARCHAR(200) NOT NULL,
    trading_name VARCHAR(200),
    tax_identifier VARCHAR(80),
    primary_email VARCHAR(320),
    primary_phone VARCHAR(50),
    credit_limit NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    registered_at DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_number_unique UNIQUE (customer_number),
    CONSTRAINT customer_tax_identifier_unique UNIQUE (tax_identifier),
    CONSTRAINT customer_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customer_status_valid CHECK (
        status IN ('prospect', 'active', 'suspended', 'closed')
    )
);

CREATE TABLE public.customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT customer_address_type_valid CHECK (
        address_type IN ('billing', 'shipping', 'registered', 'other')
    ),
    CONSTRAINT customer_address_country_valid CHECK (
        country_code ~ '^[A-Z]{2}$'
    )
);

CREATE TABLE public.category (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_code VARCHAR(40) NOT NULL,
    category_name VARCHAR(160) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT category_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.category (category_id),
    CONSTRAINT category_code_unique UNIQUE (category_code),
    CONSTRAINT category_name_unique UNIQUE (category_name),
    CONSTRAINT category_display_order_valid CHECK (display_order >= 0)
);

CREATE TABLE public.product (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    product_sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(220) NOT NULL,
    product_description TEXT,
    unit_of_measure VARCHAR(30) NOT NULL DEFAULT 'unit',
    unit_price NUMERIC(14, 2) NOT NULL,
    cost_price NUMERIC(14, 2) NOT NULL,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0.0000,
    inventory_quantity NUMERIC(16, 3) NOT NULL DEFAULT 0.000,
    reorder_level NUMERIC(16, 3) NOT NULL DEFAULT 0.000,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.category (category_id),
    CONSTRAINT product_sku_unique UNIQUE (product_sku),
    CONSTRAINT product_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_valid CHECK (
        tax_rate >= 0
        AND tax_rate <= 100
    ),
    CONSTRAINT product_inventory_valid CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_level_valid CHECK (reorder_level >= 0)
);

CREATE TABLE public.invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    assigned_employee_id BIGINT,
    invoice_number VARCHAR(50) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT invoice_employee_fk
        FOREIGN KEY (assigned_employee_id)
        REFERENCES public.employee (employee_id),
    CONSTRAINT invoice_number_unique UNIQUE (invoice_number),
    CONSTRAINT invoice_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')
    ),
    CONSTRAINT invoice_due_date_valid CHECK (due_date >= issue_date),
    CONSTRAINT invoice_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoice_subtotal_valid CHECK (subtotal >= 0),
    CONSTRAINT invoice_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT invoice_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT invoice_total_valid CHECK (
        total_amount = subtotal - discount_amount + tax_amount
    )
);

CREATE TABLE public.invoice_line (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    description VARCHAR(300) NOT NULL,
    quantity NUMERIC(16, 3) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(16, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoice (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.product (product_id),
    CONSTRAINT invoice_line_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_positive CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT invoice_line_total_valid CHECK (
        line_total = quantity * unit_price - discount_amount + tax_amount
    )
);

CREATE TABLE public.payment (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    received_by_employee_id BIGINT,
    payment_reference VARCHAR(100) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'received',
    payment_amount NUMERIC(16, 2) NOT NULL,
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    processed_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoice (invoice_id),
    CONSTRAINT payment_employee_fk
        FOREIGN KEY (received_by_employee_id)
        REFERENCES public.employee (employee_id),
    CONSTRAINT payment_reference_unique UNIQUE (payment_reference),
    CONSTRAINT payment_method_valid CHECK (
        payment_method IN ('cash', 'card', 'bank_transfer', 'check', 'other')
    ),
    CONSTRAINT payment_status_valid CHECK (
        payment_status IN ('pending', 'received', 'reversed', 'failed')
    ),
    CONSTRAINT payment_amount_positive CHECK (payment_amount > 0),
    CONSTRAINT payment_processed_valid CHECK (
        processed_at IS NULL
        OR processed_at >= created_at
    )
);

CREATE TABLE public.audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    event_type VARCHAR(40) NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_summary TEXT NOT NULL,
    client_address VARCHAR(64),
    request_identifier UUID,
    metadata TEXT,
    CONSTRAINT audit_event_employee_fk
        FOREIGN KEY (employee_id)
        REFERENCES public.employee (employee_id),
    CONSTRAINT audit_event_type_valid CHECK (
        event_type IN ('insert', 'update', 'delete', 'login', 'export', 'other')
    )
);

CREATE INDEX department_active_idx
    ON public.department (active, department_name);

CREATE INDEX employee_department_active_idx
    ON public.employee (department_id, active);

CREATE INDEX customer_status_name_idx
    ON public.customer (status, legal_name);

CREATE INDEX customer_address_customer_type_idx
    ON public.customer_address (customer_id, address_type);

CREATE INDEX category_parent_order_idx
    ON public.category (parent_category_id, display_order);

CREATE INDEX product_category_active_idx
    ON public.product (category_id, discontinued);

CREATE INDEX invoice_customer_date_idx
    ON public.invoice (customer_id, issue_date DESC);

CREATE INDEX invoice_status_due_date_idx
    ON public.invoice (invoice_status, due_date);

CREATE INDEX invoice_line_product_idx
    ON public.invoice_line (product_id);

CREATE INDEX payment_invoice_date_idx
    ON public.payment (invoice_id, payment_date DESC);

CREATE INDEX audit_event_entity_timestamp_idx
    ON public.audit_event (
        entity_name,
        entity_identifier,
        event_timestamp DESC
    );

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT ALL PRIVILEGES
    ON TABLE public.department,
       public.employee,
       public.customer,
       public.customer_address,
       public.category,
       public.product,
       public.invoice,
       public.invoice_line,
       public.payment,
       public.audit_event
    TO app_owner;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.department,
       public.employee,
       public.customer,
       public.customer_address,
       public.category,
       public.product,
       public.invoice,
       public.invoice_line,
       public.payment,
       public.audit_event
    TO app_writer;

GRANT SELECT
    ON TABLE public.department,
       public.employee,
       public.customer,
       public.customer_address,
       public.category,
       public.product,
       public.invoice,
       public.invoice_line,
       public.payment,
       public.audit_event
    TO app_readonly;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_owner;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_reporting;

GRANT app_writer TO migration_service;

GRANT SELECT
    ON public.invoice,
       public.invoice_line,
       public.payment,
       public.customer,
       public.product
    TO app_reporting;

REVOKE ALL PRIVILEGES
    ON TABLE public.audit_event
    FROM app_readonly;

GRANT SELECT
    ON public.department,
       public.employee,
       public.customer,
       public.customer_address,
       public.category,
       public.product,
       public.invoice,
       public.invoice_line,
       public.payment
    TO app_readonly;