DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_lines;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.inventory_movements;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.departments;
DROP TABLE IF EXISTS public.employees;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_owner TO app_writer;
GRANT app_reader TO app_writer;

CREATE TABLE public.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(30) NOT NULL UNIQUE,
    department_name VARCHAR(150) NOT NULL,
    description TEXT,
    manager_employee_id BIGINT,
    annual_budget NUMERIC(18, 2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_code_format
        CHECK (department_code ~ '^[A-Z0-9_-]+$'),
    CONSTRAINT departments_budget_nonnegative
        CHECK (annual_budget >= 0)
);

CREATE TABLE public.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    employee_number VARCHAR(40) NOT NULL UNIQUE,
    department_id BIGINT REFERENCES public.departments(department_id),
    manager_id BIGINT REFERENCES public.employees(employee_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    job_title VARCHAR(160) NOT NULL,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'active',
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    salary NUMERIC(18, 2),
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employees_status_valid
        CHECK (employment_status IN ('active', 'leave', 'terminated', 'pending')),
    CONSTRAINT employees_salary_nonnegative
        CHECK (salary IS NULL OR salary >= 0),
    CONSTRAINT employees_dates_valid
        CHECK (termination_date IS NULL OR termination_date >= hire_date),
    CONSTRAINT employees_email_format
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    legal_name VARCHAR(220) NOT NULL,
    display_name VARCHAR(220) NOT NULL,
    primary_email VARCHAR(320),
    primary_phone VARCHAR(40),
    tax_identifier VARCHAR(100),
    customer_status VARCHAR(30) NOT NULL DEFAULT 'prospect',
    credit_limit NUMERIC(18, 2) NOT NULL DEFAULT 0,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    account_manager_id BIGINT REFERENCES public.employees(employee_id),
    metadata_text TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE public.customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id) ON DELETE CASCADE,
    address_type VARCHAR(30) NOT NULL,
    address_line_one VARCHAR(220) NOT NULL,
    address_line_two VARCHAR(220),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'other')),
    CONSTRAINT customer_addresses_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(220) NOT NULL,
    product_description TEXT,
    category_name VARCHAR(120) NOT NULL,
    unit_of_measure VARCHAR(30) NOT NULL DEFAULT 'unit',
    unit_price NUMERIC(18, 4) NOT NULL,
    cost_price NUMERIC(18, 4) NOT NULL DEFAULT 0,
    reorder_level NUMERIC(18, 4) NOT NULL DEFAULT 0,
    current_quantity NUMERIC(18, 4) NOT NULL DEFAULT 0,
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by BIGINT REFERENCES public.employees(employee_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT products_reorder_level_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT products_quantity_nonnegative
        CHECK (current_quantity >= 0)
);

CREATE TABLE public.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    invoice_number VARCHAR(60) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id),
    billing_address_id BIGINT REFERENCES public.customer_addresses(address_id),
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issued_at TIMESTAMPTZ,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal NUMERIC(18, 2) NOT NULL DEFAULT 0,
    discount_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    grand_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_by BIGINT REFERENCES public.employees(employee_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT invoices_discount_nonnegative
        CHECK (discount_total >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_total >= 0),
    CONSTRAINT invoices_total_nonnegative
        CHECK (grand_total >= 0),
    CONSTRAINT invoices_due_after_issue
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at),
    CONSTRAINT invoices_paid_after_issue
        CHECK (paid_at IS NULL OR issued_at IS NULL OR paid_at >= issued_at)
);

CREATE TABLE public.invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES public.invoices(invoice_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES public.products(product_id),
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18, 4) NOT NULL,
    unit_price NUMERIC(18, 4) NOT NULL,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_lines_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_lines_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_lines_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT invoice_lines_invoice_line_unique
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES public.invoices(invoice_id),
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id),
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_method VARCHAR(40) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit_note', 'other')),
    CONSTRAINT payment_status_valid
        CHECK (transaction_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.inventory_movements (
    inventory_movement_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES public.products(product_id),
    employee_id BIGINT REFERENCES public.employees(employee_id),
    movement_type VARCHAR(30) NOT NULL,
    quantity NUMERIC(18, 4) NOT NULL,
    reference_code VARCHAR(120),
    movement_reason TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_movement_type_valid
        CHECK (movement_type IN ('receipt', 'sale', 'adjustment', 'return', 'transfer')),
    CONSTRAINT inventory_movement_quantity_positive
        CHECK (quantity > 0)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_employee_id BIGINT REFERENCES public.employees(employee_id),
    actor_role VARCHAR(120),
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    action_name VARCHAR(100) NOT NULL,
    operation_summary TEXT NOT NULL,
    source_application VARCHAR(160),
    source_address INET,
    correlation_identifier UUID,
    success BOOLEAN NOT NULL DEFAULT TRUE,
    failure_message TEXT,
    CONSTRAINT audit_action_name_nonempty
        CHECK (length(trim(action_name)) > 0),
    CONSTRAINT audit_entity_type_nonempty
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT audit_success_failure_consistency
        CHECK (success OR failure_message IS NOT NULL)
);

CREATE INDEX departments_active_name_idx
    ON public.departments (is_active, department_name);

CREATE INDEX employees_department_status_idx
    ON public.employees (department_id, employment_status);

CREATE INDEX employees_manager_idx
    ON public.employees (manager_id);

CREATE INDEX customers_status_manager_idx
    ON public.customers (customer_status, account_manager_id);

CREATE INDEX customer_addresses_customer_type_idx
    ON public.customer_addresses (customer_id, address_type);

CREATE INDEX products_category_active_idx
    ON public.products (category_name, is_active);

CREATE INDEX invoices_customer_status_idx
    ON public.invoices (customer_id, invoice_status);

CREATE INDEX invoices_due_status_idx
    ON public.invoices (due_at, invoice_status);

CREATE INDEX invoice_lines_product_idx
    ON public.invoice_lines (product_id);

CREATE INDEX payments_invoice_status_idx
    ON public.payment_transactions (invoice_id, transaction_status);

CREATE INDEX payments_customer_processed_idx
    ON public.payment_transactions (customer_id, processed_at);

CREATE INDEX inventory_product_occurred_idx
    ON public.inventory_movements (product_id, occurred_at);

CREATE INDEX audit_entity_time_idx
    ON public.audit_events (entity_type, entity_identifier, event_time);

REVOKE ALL ON TABLE public.departments FROM PUBLIC;
REVOKE ALL ON TABLE public.employees FROM PUBLIC;
REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.invoices FROM PUBLIC;
REVOKE ALL ON TABLE public.invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE public.payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE public.inventory_movements FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE public.departments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.employees TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.customer_addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.invoice_lines TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.inventory_movements TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.audit_events TO app_owner;

GRANT SELECT ON TABLE public.departments TO app_reader;
GRANT SELECT ON TABLE public.employees TO app_reader;
GRANT SELECT ON TABLE public.customers TO app_reader;
GRANT SELECT ON TABLE public.customer_addresses TO app_reader;
GRANT SELECT ON TABLE public.products TO app_reader;
GRANT SELECT ON TABLE public.invoices TO app_reader;
GRANT SELECT ON TABLE public.invoice_lines TO app_reader;
GRANT SELECT ON TABLE public.payment_transactions TO app_reader;
GRANT SELECT ON TABLE public.inventory_movements TO app_reader;
GRANT SELECT ON TABLE public.audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE public.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoice_lines TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.inventory_movements TO app_writer;
GRANT INSERT ON TABLE public.audit_events TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE, CREATE ON SCHEMA public TO app_writer;
GRANT USAGE, CREATE ON SCHEMA public TO app_owner;