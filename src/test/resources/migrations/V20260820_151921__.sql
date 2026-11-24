DROP INDEX IF EXISTS idx_audit_event_entity;
DROP INDEX IF EXISTS idx_payment_transaction_status;
DROP INDEX IF EXISTS idx_invoice_customer_status;
DROP INDEX IF EXISTS idx_invoice_line_product;
DROP INDEX IF EXISTS idx_customer_email;
DROP INDEX IF EXISTS idx_customer_email_unique;
DROP INDEX IF EXISTS idx_employee_email_unique;
DROP INDEX IF EXISTS idx_employee_department_status;
DROP INDEX IF EXISTS idx_product_active_category;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS migration_owner;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS
    CONNECTION LIMIT 5;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    CONNECTION LIMIT 50;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    CONNECTION LIMIT 20;

CREATE TABLE organization (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    tax_identifier varchar(80),
    industry varchar(120),
    active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_format CHECK (
        length(trim(organization_code)) BETWEEN 2 AND 40
        AND organization_code = upper(organization_code)
    ),
    CONSTRAINT organization_name_format CHECK (
        length(trim(legal_name)) >= 2
        AND length(trim(display_name)) >= 2
    )
);

CREATE TABLE department (
    department_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id),
    department_code varchar(40) NOT NULL,
    department_name varchar(160) NOT NULL,
    budget numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, department_code),
    CONSTRAINT department_budget_nonnegative CHECK (budget >= 0),
    CONSTRAINT department_code_format CHECK (
        length(trim(department_code)) BETWEEN 2 AND 40
    )
);

CREATE TABLE employee (
    employee_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id),
    department_id bigint
        REFERENCES department(department_id),
    employee_number varchar(50) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    job_title varchar(180),
    employment_status varchar(30) NOT NULL DEFAULT 'active',
    annual_salary numeric(18,2),
    hired_on date NOT NULL DEFAULT CURRENT_DATE,
    terminated_on date,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, employee_number),
    CONSTRAINT employee_status_valid CHECK (
        employment_status IN (
            'active',
            'leave',
            'terminated',
            'suspended'
        )
    ),
    CONSTRAINT employee_salary_nonnegative CHECK (
        annual_salary IS NULL OR annual_salary >= 0
    ),
    CONSTRAINT employee_dates_valid CHECK (
        terminated_on IS NULL OR terminated_on >= hired_on
    )
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id),
    account_number varchar(60) NOT NULL,
    customer_type varchar(30) NOT NULL DEFAULT 'business',
    company_name varchar(220),
    contact_first_name varchar(100),
    contact_last_name varchar(100),
    email varchar(320) NOT NULL,
    phone varchar(50),
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    current_balance numeric(18,2) NOT NULL DEFAULT 0,
    status varchar(30) NOT NULL DEFAULT 'active',
    preferences json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, account_number),
    CONSTRAINT customer_type_valid CHECK (
        customer_type IN (
            'business',
            'individual',
            'government',
            'nonprofit'
        )
    ),
    CONSTRAINT customer_status_valid CHECK (
        status IN (
            'active',
            'inactive',
            'blocked',
            'prospect'
        )
    ),
    CONSTRAINT customer_credit_limit_valid CHECK (
        credit_limit >= 0
    ),
    CONSTRAINT customer_balance_valid CHECK (
        current_balance >= 0
    )
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    address_type varchar(30) NOT NULL,
    address_line_one varchar(220) NOT NULL,
    address_line_two varchar(220),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL DEFAULT 'US',
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid CHECK (
        address_type IN (
            'billing',
            'shipping',
            'registered',
            'other'
        )
    ),
    CONSTRAINT customer_address_country_valid CHECK (
        length(country_code) = 2
        AND country_code = upper(country_code)
    )
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id),
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    category varchar(120),
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, sku),
    CONSTRAINT product_unit_price_valid CHECK (
        unit_price >= 0
    ),
    CONSTRAINT product_tax_rate_valid CHECK (
        tax_rate >= 0 AND tax_rate <= 100
    ),
    CONSTRAINT product_inventory_valid CHECK (
        inventory_quantity >= 0
    ),
    CONSTRAINT product_reorder_valid CHECK (
        reorder_threshold >= 0
    )
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id),
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    invoice_number varchar(80) NOT NULL,
    invoice_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    discount_total numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0,
    status varchar(30) NOT NULL DEFAULT 'draft',
    notes text,
    created_by bigint
        REFERENCES employee(employee_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_dates_valid CHECK (
        due_date >= invoice_date
    ),
    CONSTRAINT invoice_amounts_valid CHECK (
        subtotal >= 0
        AND tax_total >= 0
        AND discount_total >= 0
        AND total_amount >= 0
        AND paid_amount >= 0
        AND paid_amount <= total_amount
    ),
    CONSTRAINT invoice_status_valid CHECK (
        status IN (
            'draft',
            'issued',
            'partially_paid',
            'paid',
            'void',
            'overdue'
        )
    ),
    CONSTRAINT invoice_currency_valid CHECK (
        currency_code = upper(currency_code)
        AND length(currency_code) = 3
    )
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL
        REFERENCES invoice(invoice_id),
    product_id bigint
        REFERENCES product(product_id),
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_rate numeric(7,4) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_number_valid CHECK (
        line_number > 0
    ),
    CONSTRAINT invoice_line_quantity_valid CHECK (
        quantity > 0
    ),
    CONSTRAINT invoice_line_price_valid CHECK (
        unit_price >= 0
    ),
    CONSTRAINT invoice_line_discount_valid CHECK (
        discount_rate >= 0 AND discount_rate <= 100
    ),
    CONSTRAINT invoice_line_tax_valid CHECK (
        tax_rate >= 0 AND tax_rate <= 100
    ),
    CONSTRAINT invoice_line_amounts_valid CHECK (
        line_subtotal >= 0
        AND line_tax >= 0
        AND line_total >= 0
    )
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id),
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    invoice_id bigint
        REFERENCES invoice(invoice_id),
    external_reference varchar(180),
    payment_method varchar(40) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    failure_reason text,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_amount_valid CHECK (
        amount > 0
    ),
    CONSTRAINT payment_method_valid CHECK (
        payment_method IN (
            'card',
            'bank_transfer',
            'cash',
            'check',
            'credit'
        )
    ),
    CONSTRAINT payment_status_valid CHECK (
        transaction_status IN (
            'pending',
            'authorized',
            'captured',
            'failed',
            'refunded'
        )
    ),
    CONSTRAINT payment_currency_valid CHECK (
        currency_code = upper(currency_code)
        AND length(currency_code) = 3
    )
);

CREATE TABLE application_setting (
    setting_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES organization(organization_id),
    setting_key varchar(180) NOT NULL,
    setting_value text,
    value_type varchar(30) NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, setting_key),
    CONSTRAINT application_setting_type_valid CHECK (
        value_type IN (
            'text',
            'integer',
            'numeric',
            'boolean',
            'json',
            'date'
        )
    )
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES organization(organization_id),
    actor_employee_id bigint
        REFERENCES employee(employee_id),
    actor_role varchar(100),
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    event_payload json,
    request_identifier varchar(180),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_valid CHECK (
        length(trim(event_type)) >= 3
    ),
    CONSTRAINT audit_entity_type_valid CHECK (
        length(trim(entity_type)) >= 2
    )
);

CREATE UNIQUE INDEX idx_employee_email_unique
    ON employee (lower(email));

CREATE UNIQUE INDEX idx_customer_email_unique
    ON customer (organization_id, lower(email));

CREATE INDEX idx_customer_email
    ON customer (lower(email));

CREATE INDEX idx_invoice_customer_status
    ON invoice (customer_id, status, due_date);

CREATE INDEX idx_invoice_line_product
    ON invoice_line (product_id, invoice_id);

CREATE INDEX idx_payment_transaction_status
    ON payment_transaction (transaction_status, created_at);

CREATE INDEX idx_audit_event_entity
    ON audit_event (entity_type, entity_id, occurred_at);

CREATE INDEX idx_employee_department_status
    ON employee (department_id, employment_status);

CREATE INDEX idx_product_active_category
    ON product (organization_id, active, category);

REVOKE ALL ON TABLE
    organization,
    department,
    employee,
    customer,
    customer_address,
    product,
    invoice,
    invoice_line,
    payment_transaction,
    application_setting,
    audit_event
FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE
    organization,
    department,
    employee,
    customer,
    customer_address,
    product,
    invoice,
    invoice_line,
    payment_transaction,
    application_setting,
    audit_event
TO application_user;

GRANT SELECT ON TABLE
    organization,
    department,
    employee,
    customer,
    customer_address,
    product,
    invoice,
    invoice_line,
    payment_transaction,
    application_setting,
    audit_event
TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
TO application_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    organization,
    department,
    employee,
    customer,
    customer_address,
    product,
    invoice,
    invoice_line,
    payment_transaction,
    application_setting,
    audit_event
TO migration_owner;

GRANT application_user TO migration_owner;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

REVOKE ALL ON SCHEMA public FROM reporting_user;

GRANT USAGE ON SCHEMA public TO reporting_user;

REVOKE INSERT, UPDATE, DELETE ON TABLE
    organization,
    department,
    employee,
    customer,
    customer_address,
    product,
    invoice,
    invoice_line,
    payment_transaction,
    application_setting,
    audit_event
FROM reporting_user;