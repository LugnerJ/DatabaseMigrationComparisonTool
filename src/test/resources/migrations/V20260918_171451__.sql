DROP VIEW IF EXISTS public.reporting_order_summary;
DROP VIEW IF EXISTS public.customer_account_overview;
DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.payment_transaction;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.sales_order;
DROP TABLE IF EXISTS public.product_catalog;
DROP TABLE IF EXISTS public.customer_account;
DROP TABLE IF EXISTS public.employee_profile;
DROP TABLE IF EXISTS public.department;
DROP TABLE IF EXISTS public.organization;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_operator;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.organization (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    industry_name VARCHAR(120),
    headquarters_country CHAR(2) NOT NULL,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    annual_revenue NUMERIC(20,2),
    established_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_format
        CHECK (length(trim(organization_code)) >= 3),
    CONSTRAINT organization_revenue_nonnegative
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0)
);

CREATE TABLE public.department (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    department_code VARCHAR(40) NOT NULL,
    department_name VARCHAR(160) NOT NULL,
    cost_center VARCHAR(40),
    manager_name VARCHAR(180),
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT department_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT department_unique_code
        UNIQUE (organization_id, department_code),
    CONSTRAINT department_budget_nonnegative
        CHECK (budget_amount >= 0)
);

CREATE TABLE public.employee_profile (
    employee_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    department_id BIGINT,
    employee_number VARCHAR(50) NOT NULL,
    given_name VARCHAR(100) NOT NULL,
    family_name VARCHAR(100) NOT NULL,
    work_email VARCHAR(240) NOT NULL,
    job_title VARCHAR(180) NOT NULL,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'active',
    hire_date DATE NOT NULL,
    termination_date DATE,
    base_salary NUMERIC(16,2),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employee_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT employee_department_fk
        FOREIGN KEY (department_id)
        REFERENCES public.department (department_id)
        ON DELETE RESTRICT,
    CONSTRAINT employee_unique_number
        UNIQUE (organization_id, employee_number),
    CONSTRAINT employee_unique_email
        UNIQUE (work_email),
    CONSTRAINT employee_status_valid
        CHECK (employment_status IN ('active', 'leave', 'terminated', 'contractor')),
    CONSTRAINT employee_dates_valid
        CHECK (termination_date IS NULL OR termination_date >= hire_date),
    CONSTRAINT employee_salary_valid
        CHECK (base_salary IS NULL OR base_salary >= 0)
);

CREATE TABLE public.customer_account (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_customer_code VARCHAR(80) NOT NULL,
    legal_name VARCHAR(240) NOT NULL,
    trading_name VARCHAR(240),
    billing_email VARCHAR(240),
    billing_country CHAR(2) NOT NULL,
    customer_segment VARCHAR(40) NOT NULL DEFAULT 'standard',
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0,
    account_balance NUMERIC(18,2) NOT NULL DEFAULT 0,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT customer_unique_external_code
        UNIQUE (organization_id, external_customer_code),
    CONSTRAINT customer_credit_limit_valid
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_segment_valid
        CHECK (customer_segment IN ('standard', 'premium', 'enterprise', 'government')),
    CONSTRAINT customer_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed', 'prospect'))
);

CREATE TABLE public.product_catalog (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    product_category VARCHAR(120) NOT NULL,
    unit_of_measure VARCHAR(30) NOT NULL DEFAULT 'unit',
    list_price NUMERIC(18,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    inventory_quantity NUMERIC(18,4) NOT NULL DEFAULT 0,
    reorder_threshold NUMERIC(18,4) NOT NULL DEFAULT 0,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT product_unique_sku
        UNIQUE (organization_id, sku),
    CONSTRAINT product_price_valid
        CHECK (list_price >= 0),
    CONSTRAINT product_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_inventory_valid
        CHECK (inventory_quantity >= 0 AND reorder_threshold >= 0)
);

CREATE TABLE public.sales_order (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    order_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    requested_delivery_date DATE,
    shipping_country CHAR(2),
    shipping_postal_code VARCHAR(30),
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_by_employee_id BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer_account (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_employee_fk
        FOREIGN KEY (created_by_employee_id)
        REFERENCES public.employee_profile (employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_unique_number
        UNIQUE (organization_id, order_number),
    CONSTRAINT order_status_valid
        CHECK (order_status IN ('draft', 'submitted', 'approved', 'fulfilled', 'cancelled')),
    CONSTRAINT order_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND total_amount = subtotal_amount - discount_amount + tax_amount
        )
);

CREATE TABLE public.order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_percent NUMERIC(7,4) NOT NULL DEFAULT 0,
    tax_percent NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(18,2) NOT NULL,
    line_tax NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.product_catalog (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_item_unique_line
        UNIQUE (order_id, line_number),
    CONSTRAINT order_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_item_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid
        CHECK (discount_percent >= 0 AND discount_percent <= 100),
    CONSTRAINT order_item_tax_valid
        CHECK (tax_percent >= 0 AND tax_percent <= 100),
    CONSTRAINT order_item_totals_valid
        CHECK (
            line_subtotal >= 0
            AND line_tax >= 0
            AND line_total >= 0
            AND line_total = line_subtotal + line_tax
        )
);

CREATE TABLE public.payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_id BIGINT,
    transaction_reference VARCHAR(120) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    payment_amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT payment_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer_account (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON DELETE RESTRICT,
    CONSTRAINT payment_unique_reference
        UNIQUE (organization_id, transaction_reference),
    CONSTRAINT payment_amount_valid
        CHECK (payment_amount > 0),
    CONSTRAINT payment_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')),
    CONSTRAINT payment_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded'))
);

CREATE TABLE public.audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_employee_id BIGINT,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(80) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_identifier VARCHAR(160),
    source_application VARCHAR(120),
    source_ip_address VARCHAR(45),
    event_summary VARCHAR(500) NOT NULL,
    event_details TEXT,
    success_flag BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT audit_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON DELETE RESTRICT,
    CONSTRAINT audit_employee_fk
        FOREIGN KEY (actor_employee_id)
        REFERENCES public.employee_profile (employee_id)
        ON DELETE RESTRICT
);

CREATE INDEX organization_active_idx
    ON public.organization (active_flag, display_name);

CREATE INDEX department_organization_active_idx
    ON public.department (organization_id, active_flag, department_name);

CREATE INDEX employee_department_status_idx
    ON public.employee_profile (department_id, employment_status, family_name);

CREATE INDEX customer_account_status_idx
    ON public.customer_account (organization_id, account_status, customer_segment);

CREATE INDEX product_category_active_idx
    ON public.product_catalog (organization_id, product_category, active_flag);

CREATE INDEX sales_order_customer_date_idx
    ON public.sales_order (customer_id, order_date DESC, order_status);

CREATE INDEX sales_order_status_date_idx
    ON public.sales_order (organization_id, order_status, order_date DESC);

CREATE INDEX order_item_product_idx
    ON public.order_item (product_id, order_id);

CREATE INDEX payment_customer_status_idx
    ON public.payment_transaction (customer_id, payment_status, created_at DESC);

CREATE INDEX audit_entity_timestamp_idx
    ON public.audit_event (entity_type, entity_identifier, event_timestamp DESC);

CREATE VIEW public.customer_account_overview AS
SELECT
    c.customer_id,
    c.organization_id,
    c.external_customer_code,
    c.legal_name,
    c.trading_name,
    c.billing_country,
    c.customer_segment,
    c.account_status,
    c.credit_limit,
    c.account_balance,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(
        SUM(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'),
        0
    ) AS lifetime_order_value,
    MAX(o.order_date) AS latest_order_date,
    COUNT(DISTINCT p.payment_id)
        FILTER (WHERE p.payment_status = 'settled') AS settled_payment_count
FROM public.customer_account AS c
LEFT JOIN public.sales_order AS o
    ON o.customer_id = c.customer_id
LEFT JOIN public.payment_transaction AS p
    ON p.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.organization_id,
    c.external_customer_code,
    c.legal_name,
    c.trading_name,
    c.billing_country,
    c.customer_segment,
    c.account_status,
    c.credit_limit,
    c.account_balance;

CREATE VIEW public.reporting_order_summary AS
SELECT
    o.order_id,
    o.organization_id,
    o.order_number,
    o.order_status,
    o.order_date,
    c.external_customer_code,
    c.legal_name AS customer_name,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.total_amount,
    o.currency_code,
    COALESCE(
        SUM(p.payment_amount) FILTER (WHERE p.payment_status = 'settled'),
        0
    ) AS settled_amount,
    o.total_amount
        - COALESCE(
            SUM(p.payment_amount) FILTER (WHERE p.payment_status = 'settled'),
            0
        ) AS outstanding_amount
FROM public.sales_order AS o
INNER JOIN public.customer_account AS c
    ON c.customer_id = o.customer_id
LEFT JOIN public.order_item AS oi
    ON oi.order_id = o.order_id
LEFT JOIN public.payment_transaction AS p
    ON p.order_id = o.order_id
GROUP BY
    o.order_id,
    o.organization_id,
    o.order_number,
    o.order_status,
    o.order_date,
    c.external_customer_code,
    c.legal_name,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.total_amount,
    o.currency_code;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_operator;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public
    TO migration_operator;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public
    TO migration_operator;

GRANT SELECT, INSERT, UPDATE
    ON public.organization
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.department
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.employee_profile
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.customer_account
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.product_catalog
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.sales_order
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.order_item
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.payment_transaction
    TO application_writer;

GRANT INSERT
    ON public.audit_event
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.organization_organization_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.department_department_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.employee_profile_employee_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.customer_account_customer_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.product_catalog_product_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.sales_order_order_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.order_item_order_item_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.payment_transaction_payment_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.audit_event_audit_event_id_seq
    TO application_writer;

GRANT SELECT
    ON public.organization
    TO reporting_reader;

GRANT SELECT
    ON public.department
    TO reporting_reader;

GRANT SELECT
    ON public.employee_profile
    TO reporting_reader;

GRANT SELECT
    ON public.customer_account
    TO reporting_reader;

GRANT SELECT
    ON public.product_catalog
    TO reporting_reader;

GRANT SELECT
    ON public.sales_order
    TO reporting_reader;

GRANT SELECT
    ON public.order_item
    TO reporting_reader;

GRANT SELECT
    ON public.payment_transaction
    TO reporting_reader;

GRANT SELECT
    ON public.audit_event
    TO reporting_reader;

GRANT SELECT
    ON public.customer_account_overview
    TO reporting_reader;

GRANT SELECT
    ON public.reporting_order_summary
    TO reporting_reader;

GRANT application_writer
    TO migration_operator;

GRANT reporting_reader
    TO migration_operator;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.organization
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.department
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.employee_profile
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.customer_account
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.product_catalog
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.sales_order
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.order_item
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.payment_transaction
    FROM reporting_reader;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON public.audit_event
    FROM reporting_reader;