DROP VIEW IF EXISTS migration_audit_log;
DROP VIEW IF EXISTS migration_customer_summary;
DROP TABLE IF EXISTS migration_invoice_item;
DROP TABLE IF EXISTS migration_invoice;
DROP TABLE IF EXISTS migration_payment;
DROP TABLE IF EXISTS migration_subscription_event;
DROP TABLE IF EXISTS migration_subscription;
DROP TABLE IF EXISTS migration_customer_tag;
DROP TABLE IF EXISTS migration_tag;
DROP TABLE IF EXISTS migration_customer_address;
DROP TABLE IF EXISTS migration_address;
DROP TABLE IF EXISTS migration_customer;
DROP TABLE IF EXISTS migration_account;
DROP TABLE IF EXISTS migration_audit_event;
DROP TABLE IF EXISTS migration_department;
DROP TABLE IF EXISTS migration_employee;
DROP ROLE IF EXISTS migration_analytics_reader;
DROP ROLE IF EXISTS migration_application_user;
DROP ROLE IF EXISTS migration_data_owner;

CREATE ROLE migration_data_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_analytics_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT migration_data_owner TO migration_application_user;

CREATE TABLE migration_department (
    department_id bigint PRIMARY KEY,
    department_code varchar(32) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    budget_amount numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT migration_department_budget_nonnegative CHECK (budget_amount >= 0),
    CONSTRAINT migration_department_code_normalized CHECK (department_code = upper(department_code))
);

CREATE TABLE migration_employee (
    employee_id bigint PRIMARY KEY,
    department_id bigint NOT NULL,
    employee_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    employment_status varchar(24) NOT NULL DEFAULT 'active',
    annual_salary numeric(18,2) NOT NULL,
    hired_at date NOT NULL,
    manager_employee_id bigint,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT migration_employee_department_fk
        FOREIGN KEY (department_id)
        REFERENCES migration_department (department_id)
        ON UPDATE CASCADE,
    CONSTRAINT migration_employee_manager_fk
        FOREIGN KEY (manager_employee_id)
        REFERENCES migration_employee (employee_id)
        ON UPDATE CASCADE,
    CONSTRAINT migration_employee_salary_positive CHECK (annual_salary > 0),
    CONSTRAINT migration_employee_status_valid
        CHECK (employment_status IN ('active', 'leave', 'terminated'))
);

CREATE TABLE migration_account (
    account_id bigint PRIMARY KEY,
    account_number varchar(48) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_type varchar(32) NOT NULL,
    opened_at date NOT NULL DEFAULT current_date,
    closed_at date,
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    risk_rating smallint NOT NULL DEFAULT 3,
    created_by_employee_id bigint NOT NULL,
    CONSTRAINT migration_account_employee_fk
        FOREIGN KEY (created_by_employee_id)
        REFERENCES migration_employee (employee_id)
        ON UPDATE CASCADE,
    CONSTRAINT migration_account_dates_valid
        CHECK (closed_at IS NULL OR closed_at >= opened_at),
    CONSTRAINT migration_account_credit_limit_valid CHECK (credit_limit >= 0),
    CONSTRAINT migration_account_risk_rating_valid CHECK (risk_rating BETWEEN 1 AND 5),
    CONSTRAINT migration_account_type_valid
        CHECK (account_type IN ('business', 'consumer', 'government', 'internal'))
);

CREATE TABLE migration_customer (
    customer_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    external_reference varchar(100) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    customer_kind varchar(24) NOT NULL,
    tax_identifier varchar(80),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    credit_score integer,
    is_active boolean NOT NULL DEFAULT true,
    registered_at timestamptz NOT NULL DEFAULT current_timestamp,
    last_reviewed_at timestamptz,
    CONSTRAINT migration_customer_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_account (account_id)
        ON UPDATE CASCADE,
    CONSTRAINT migration_customer_kind_valid
        CHECK (customer_kind IN ('individual', 'company', 'nonprofit')),
    CONSTRAINT migration_customer_credit_score_valid
        CHECK (credit_score IS NULL OR credit_score BETWEEN 1 AND 1000),
    CONSTRAINT migration_customer_currency_valid
        CHECK (preferred_currency = upper(preferred_currency)),
    CONSTRAINT migration_customer_review_valid
        CHECK (last_reviewed_at IS NULL OR last_reviewed_at >= registered_at)
);

CREATE TABLE migration_address (
    address_id bigint PRIMARY KEY,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region_code varchar(32),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    verified_at timestamptz,
    CONSTRAINT migration_address_country_valid CHECK (country_code = upper(country_code)),
    CONSTRAINT migration_address_latitude_valid
        CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90),
    CONSTRAINT migration_address_longitude_valid
        CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180)
);

CREATE TABLE migration_customer_address (
    customer_id bigint NOT NULL,
    address_id bigint NOT NULL,
    address_kind varchar(24) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    effective_from date NOT NULL DEFAULT current_date,
    effective_until date,
    PRIMARY KEY (customer_id, address_id, address_kind),
    CONSTRAINT migration_customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_customer_address_address_fk
        FOREIGN KEY (address_id)
        REFERENCES migration_address (address_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_customer_address_kind_valid
        CHECK (address_kind IN ('billing', 'shipping', 'registered', 'mailing')),
    CONSTRAINT migration_customer_address_period_valid
        CHECK (effective_until IS NULL OR effective_until >= effective_from)
);

CREATE TABLE migration_tag (
    tag_id bigint PRIMARY KEY,
    tag_name varchar(80) NOT NULL UNIQUE,
    tag_description varchar(500),
    severity smallint NOT NULL DEFAULT 1,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT migration_tag_severity_valid CHECK (severity BETWEEN 1 AND 5)
);

CREATE TABLE migration_customer_tag (
    customer_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_by_employee_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT current_timestamp,
    assignment_note varchar(500),
    PRIMARY KEY (customer_id, tag_id),
    CONSTRAINT migration_customer_tag_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_customer_tag_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES migration_tag (tag_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_customer_tag_employee_fk
        FOREIGN KEY (assigned_by_employee_id)
        REFERENCES migration_employee (employee_id)
        ON UPDATE CASCADE
);

CREATE TABLE migration_subscription (
    subscription_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    subscription_code varchar(80) NOT NULL UNIQUE,
    plan_name varchar(120) NOT NULL,
    status varchar(24) NOT NULL DEFAULT 'trial',
    started_at timestamptz NOT NULL DEFAULT current_timestamp,
    cancelled_at timestamptz,
    renewal_interval_months smallint NOT NULL DEFAULT 1,
    recurring_amount numeric(18,2) NOT NULL,
    CONSTRAINT migration_subscription_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_subscription_status_valid
        CHECK (status IN ('trial', 'active', 'paused', 'cancelled')),
    CONSTRAINT migration_subscription_interval_valid
        CHECK (renewal_interval_months IN (1, 3, 6, 12)),
    CONSTRAINT migration_subscription_amount_valid CHECK (recurring_amount >= 0),
    CONSTRAINT migration_subscription_cancelled_valid
        CHECK (cancelled_at IS NULL OR cancelled_at >= started_at)
);

CREATE TABLE migration_subscription_event (
    event_id bigint PRIMARY KEY,
    subscription_id bigint NOT NULL,
    event_type varchar(32) NOT NULL,
    event_at timestamptz NOT NULL DEFAULT current_timestamp,
    event_source varchar(80) NOT NULL,
    event_payload json,
    CONSTRAINT migration_subscription_event_subscription_fk
        FOREIGN KEY (subscription_id)
        REFERENCES migration_subscription (subscription_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_subscription_event_type_valid
        CHECK (event_type IN ('created', 'renewed', 'paused', 'resumed', 'cancelled', 'payment_failed'))
);

CREATE TABLE migration_invoice (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    subscription_id bigint,
    invoice_number varchar(80) NOT NULL UNIQUE,
    issued_at date NOT NULL DEFAULT current_date,
    due_at date NOT NULL,
    paid_at date,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    status varchar(24) NOT NULL DEFAULT 'issued',
    CONSTRAINT migration_invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT migration_invoice_subscription_fk
        FOREIGN KEY (subscription_id)
        REFERENCES migration_subscription (subscription_id)
        ON UPDATE CASCADE,
    CONSTRAINT migration_invoice_dates_valid
        CHECK (due_at >= issued_at AND (paid_at IS NULL OR paid_at >= issued_at)),
    CONSTRAINT migration_invoice_amounts_valid
        CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND discount_amount >= 0),
    CONSTRAINT migration_invoice_status_valid
        CHECK (status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue'))
);

CREATE TABLE migration_invoice_item (
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    item_sequence integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(16,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    UNIQUE (invoice_id, item_sequence),
    CONSTRAINT migration_invoice_item_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_invoice_item_values_valid
        CHECK (quantity > 0 AND unit_price >= 0 AND tax_rate >= 0 AND line_total >= 0)
);

CREATE TABLE migration_payment (
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    payment_reference varchar(100) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    payment_amount numeric(18,2) NOT NULL,
    payment_currency char(3) NOT NULL DEFAULT 'USD',
    received_at timestamptz NOT NULL DEFAULT current_timestamp,
    settled_at timestamptz,
    payment_status varchar(24) NOT NULL DEFAULT 'received',
    CONSTRAINT migration_payment_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_payment_amount_valid CHECK (payment_amount > 0),
    CONSTRAINT migration_payment_status_valid
        CHECK (payment_status IN ('received', 'settled', 'reversed', 'failed')),
    CONSTRAINT migration_payment_settlement_valid
        CHECK (settled_at IS NULL OR settled_at >= received_at)
);

CREATE TABLE migration_audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    operation_name varchar(32) NOT NULL,
    actor_name varchar(160) NOT NULL,
    occurred_at timestamptz NOT NULL DEFAULT current_timestamp,
    old_value json,
    new_value json,
    request_identifier varchar(120),
    CONSTRAINT migration_audit_operation_valid
        CHECK (operation_name IN ('insert', 'update', 'delete', 'login', 'export')),
    CONSTRAINT migration_audit_values_valid
        CHECK (old_value IS NOT NULL OR new_value IS NOT NULL)
);

CREATE INDEX migration_employee_department_idx
    ON migration_employee (department_id, employment_status);

CREATE INDEX migration_customer_account_idx
    ON migration_customer (account_id, is_active);

CREATE INDEX migration_customer_registered_idx
    ON migration_customer (registered_at DESC);

CREATE INDEX migration_customer_address_primary_idx
    ON migration_customer_address (customer_id, is_primary);

CREATE INDEX migration_subscription_customer_status_idx
    ON migration_subscription (customer_id, status);

CREATE INDEX migration_subscription_event_time_idx
    ON migration_subscription_event (subscription_id, event_at DESC);

CREATE INDEX migration_invoice_customer_status_idx
    ON migration_invoice (customer_id, status, due_at);

CREATE INDEX migration_invoice_item_invoice_idx
    ON migration_invoice_item (invoice_id, item_sequence);

CREATE INDEX migration_payment_invoice_time_idx
    ON migration_payment (invoice_id, received_at DESC);

CREATE INDEX migration_audit_entity_time_idx
    ON migration_audit_event (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW migration_customer_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.customer_kind,
    c.is_active,
    count(DISTINCT s.subscription_id) AS subscription_count,
    count(DISTINCT i.invoice_id) AS invoice_count,
    coalesce(sum(i.subtotal_amount + i.tax_amount - i.discount_amount), 0::numeric) AS invoiced_amount,
    coalesce(sum(p.payment_amount), 0::numeric) AS paid_amount,
    max(i.issued_at) AS latest_invoice_date,
    max(p.received_at) AS latest_payment_at
FROM migration_customer AS c
LEFT JOIN migration_subscription AS s
    ON s.customer_id = c.customer_id
LEFT JOIN migration_invoice AS i
    ON i.customer_id = c.customer_id
LEFT JOIN migration_payment AS p
    ON p.invoice_id = i.invoice_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.customer_kind,
    c.is_active;

CREATE VIEW migration_audit_log AS
SELECT
    audit_event_id,
    entity_name,
    entity_identifier,
    operation_name,
    actor_name,
    occurred_at,
    request_identifier,
    CASE
        WHEN old_value IS NULL THEN 'created'
        WHEN new_value IS NULL THEN 'removed'
        WHEN old_value::text = new_value::text THEN 'unchanged'
        ELSE 'changed'
    END AS change_class,
    old_value,
    new_value
FROM migration_audit_event;

GRANT USAGE ON SCHEMA public TO migration_application_user;
GRANT USAGE ON SCHEMA public TO migration_analytics_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    migration_department,
    migration_employee,
    migration_account,
    migration_customer,
    migration_address,
    migration_customer_address,
    migration_tag,
    migration_customer_tag,
    migration_subscription,
    migration_subscription_event,
    migration_invoice,
    migration_invoice_item,
    migration_payment,
    migration_audit_event
TO migration_application_user;

GRANT SELECT ON
    migration_department,
    migration_employee,
    migration_account,
    migration_customer,
    migration_address,
    migration_customer_address,
    migration_tag,
    migration_customer_tag,
    migration_subscription,
    migration_subscription_event,
    migration_invoice,
    migration_invoice_item,
    migration_payment,
    migration_audit_event,
    migration_customer_summary,
    migration_audit_log
TO migration_analytics_reader;

GRANT ALL PRIVILEGES ON
    migration_department,
    migration_employee,
    migration_account,
    migration_customer,
    migration_address,
    migration_customer_address,
    migration_tag,
    migration_customer_tag,
    migration_subscription,
    migration_subscription_event,
    migration_invoice,
    migration_invoice_item,
    migration_payment,
    migration_audit_event
TO migration_data_owner;

GRANT SELECT ON
    migration_customer_summary,
    migration_audit_log
TO migration_data_owner;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
ON migration_customer_summary
FROM PUBLIC;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
ON migration_audit_log
FROM PUBLIC;

REVOKE ALL PRIVILEGES
ON migration_audit_event
FROM migration_analytics_reader;

GRANT SELECT
ON migration_audit_event
TO migration_analytics_reader;