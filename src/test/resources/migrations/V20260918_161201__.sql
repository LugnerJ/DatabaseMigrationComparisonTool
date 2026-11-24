CREATE SCHEMA IF NOT EXISTS enterprise_migration;

DROP ROLE IF EXISTS enterprise_readonly;
DROP ROLE IF EXISTS enterprise_writer;
DROP ROLE IF EXISTS enterprise_auditor;
DROP ROLE IF EXISTS enterprise_app_user;

DROP TABLE IF EXISTS enterprise_migration.audit_event;
DROP TABLE IF EXISTS enterprise_migration.payment_transaction;
DROP TABLE IF EXISTS enterprise_migration.invoice_line;
DROP TABLE IF EXISTS enterprise_migration.invoice;
DROP TABLE IF EXISTS enterprise_migration.product_category_assignment;
DROP TABLE IF EXISTS enterprise_migration.product;
DROP TABLE IF EXISTS enterprise_migration.category;
DROP TABLE IF EXISTS enterprise_migration.customer_address;
DROP TABLE IF EXISTS enterprise_migration.customer;
DROP TABLE IF EXISTS enterprise_migration.address;
DROP TABLE IF EXISTS enterprise_migration.employee;
DROP TABLE IF EXISTS enterprise_migration.department;
DROP TABLE IF EXISTS enterprise_migration.organization;
DROP SEQUENCE IF EXISTS enterprise_migration.audit_event_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.payment_transaction_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.invoice_line_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.invoice_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.product_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.category_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.customer_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.address_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.employee_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.department_id_seq;
DROP SEQUENCE IF EXISTS enterprise_migration.organization_id_seq;

CREATE ROLE enterprise_readonly NOLOGIN;
CREATE ROLE enterprise_writer NOLOGIN;
CREATE ROLE enterprise_auditor NOLOGIN;
CREATE USER enterprise_app_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION
    NOBYPASSRLS;

GRANT enterprise_readonly TO enterprise_app_user;
GRANT enterprise_writer TO enterprise_app_user;
GRANT enterprise_auditor TO enterprise_app_user;

CREATE SEQUENCE enterprise_migration.organization_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.department_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.employee_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.address_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.customer_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.category_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.product_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.invoice_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.invoice_line_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.payment_transaction_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE enterprise_migration.audit_event_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE enterprise_migration.organization (
    organization_id bigint NOT NULL DEFAULT nextval('enterprise_migration.organization_id_seq'),
    organization_code varchar(40) NOT NULL,
    legal_name varchar(200) NOT NULL,
    display_name varchar(160) NOT NULL,
    registration_number varchar(80),
    primary_email varchar(320),
    active boolean NOT NULL DEFAULT true,
    metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_pk PRIMARY KEY (organization_id),
    CONSTRAINT organization_code_uq UNIQUE (organization_code),
    CONSTRAINT organization_legal_name_uq UNIQUE (legal_name),
    CONSTRAINT organization_code_ck CHECK (length(btrim(organization_code)) >= 3),
    CONSTRAINT organization_name_ck CHECK (length(btrim(legal_name)) >= 2)
);

CREATE TABLE enterprise_migration.department (
    department_id bigint NOT NULL DEFAULT nextval('enterprise_migration.department_id_seq'),
    organization_id bigint NOT NULL,
    department_code varchar(40) NOT NULL,
    department_name varchar(160) NOT NULL,
    cost_center varchar(60),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT department_pk PRIMARY KEY (department_id),
    CONSTRAINT department_organization_code_uq UNIQUE (organization_id, department_code),
    CONSTRAINT department_organization_name_uq UNIQUE (organization_id, department_name),
    CONSTRAINT department_organization_fk FOREIGN KEY (organization_id)
        REFERENCES enterprise_migration.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT department_code_ck CHECK (length(btrim(department_code)) >= 2)
);

CREATE TABLE enterprise_migration.employee (
    employee_id bigint NOT NULL DEFAULT nextval('enterprise_migration.employee_id_seq'),
    organization_id bigint NOT NULL,
    department_id bigint,
    employee_number varchar(50) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    work_email varchar(320) NOT NULL,
    job_title varchar(160),
    employment_status varchar(30) NOT NULL DEFAULT 'active',
    hired_on date NOT NULL,
    terminated_on date,
    salary_amount numeric(14,2),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employee_pk PRIMARY KEY (employee_id),
    CONSTRAINT employee_organization_number_uq UNIQUE (organization_id, employee_number),
    CONSTRAINT employee_work_email_uq UNIQUE (work_email),
    CONSTRAINT employee_organization_fk FOREIGN KEY (organization_id)
        REFERENCES enterprise_migration.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT employee_department_fk FOREIGN KEY (department_id)
        REFERENCES enterprise_migration.department (department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT employee_status_ck CHECK (employment_status IN ('active', 'leave', 'terminated')),
    CONSTRAINT employee_dates_ck CHECK (terminated_on IS NULL OR terminated_on >= hired_on),
    CONSTRAINT employee_salary_ck CHECK (salary_amount IS NULL OR salary_amount >= 0)
);

CREATE TABLE enterprise_migration.address (
    address_id bigint NOT NULL DEFAULT nextval('enterprise_migration.address_id_seq'),
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_pk PRIMARY KEY (address_id),
    CONSTRAINT address_country_ck CHECK (country_code = upper(country_code)),
    CONSTRAINT address_latitude_ck CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90),
    CONSTRAINT address_longitude_ck CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180)
);

CREATE TABLE enterprise_migration.customer (
    customer_id bigint NOT NULL DEFAULT nextval('enterprise_migration.customer_id_seq'),
    organization_id bigint NOT NULL,
    customer_number varchar(50) NOT NULL,
    legal_name varchar(200) NOT NULL,
    contact_first_name varchar(100),
    contact_last_name varchar(100),
    email varchar(320),
    phone varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'prospect',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_pk PRIMARY KEY (customer_id),
    CONSTRAINT customer_organization_number_uq UNIQUE (organization_id, customer_number),
    CONSTRAINT customer_organization_fk FOREIGN KEY (organization_id)
        REFERENCES enterprise_migration.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_status_ck CHECK (customer_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_credit_limit_ck CHECK (credit_limit >= 0)
);

CREATE TABLE enterprise_migration.customer_address (
    customer_id bigint NOT NULL,
    address_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_pk PRIMARY KEY (customer_id, address_id, address_type),
    CONSTRAINT customer_address_customer_fk FOREIGN KEY (customer_id)
        REFERENCES enterprise_migration.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_address_address_fk FOREIGN KEY (address_id)
        REFERENCES enterprise_migration.address (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_address_type_ck CHECK (address_type IN ('billing', 'shipping', 'registered'))
);

CREATE TABLE enterprise_migration.category (
    category_id bigint NOT NULL DEFAULT nextval('enterprise_migration.category_id_seq'),
    parent_category_id bigint,
    category_code varchar(50) NOT NULL,
    category_name varchar(160) NOT NULL,
    description text,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT category_pk PRIMARY KEY (category_id),
    CONSTRAINT category_code_uq UNIQUE (category_code),
    CONSTRAINT category_name_uq UNIQUE (category_name),
    CONSTRAINT category_parent_fk FOREIGN KEY (parent_category_id)
        REFERENCES enterprise_migration.category (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT category_not_self_ck CHECK (parent_category_id IS NULL OR parent_category_id <> category_id)
);

CREATE TABLE enterprise_migration.product (
    product_id bigint NOT NULL DEFAULT nextval('enterprise_migration.product_id_seq'),
    organization_id bigint NOT NULL,
    category_id bigint,
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    description text,
    unit_of_measure varchar(20) NOT NULL DEFAULT 'each',
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity numeric(16,3) NOT NULL DEFAULT 0,
    reorder_level numeric(16,3) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_pk PRIMARY KEY (product_id),
    CONSTRAINT product_organization_sku_uq UNIQUE (organization_id, sku),
    CONSTRAINT product_organization_fk FOREIGN KEY (organization_id)
        REFERENCES enterprise_migration.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_category_fk FOREIGN KEY (category_id)
        REFERENCES enterprise_migration.category (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_unit_price_ck CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_ck CHECK (tax_rate BETWEEN 0 AND 100),
    CONSTRAINT product_inventory_ck CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_ck CHECK (reorder_level >= 0)
);

CREATE TABLE enterprise_migration.product_category_assignment (
    product_id bigint NOT NULL,
    category_id bigint NOT NULL,
    assignment_priority integer NOT NULL DEFAULT 1,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_assignment_pk PRIMARY KEY (product_id, category_id),
    CONSTRAINT product_category_assignment_product_fk FOREIGN KEY (product_id)
        REFERENCES enterprise_migration.product (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_category_assignment_category_fk FOREIGN KEY (category_id)
        REFERENCES enterprise_migration.category (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_category_assignment_priority_ck CHECK (assignment_priority > 0)
);

CREATE TABLE enterprise_migration.invoice (
    invoice_id bigint NOT NULL DEFAULT nextval('enterprise_migration.invoice_id_seq'),
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_on date NOT NULL DEFAULT CURRENT_DATE,
    due_on date,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_pk PRIMARY KEY (invoice_id),
    CONSTRAINT invoice_organization_number_uq UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_organization_fk FOREIGN KEY (organization_id)
        REFERENCES enterprise_migration.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_customer_fk FOREIGN KEY (customer_id)
        REFERENCES enterprise_migration.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_status_ck CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_dates_ck CHECK (due_on IS NULL OR due_on >= issued_on),
    CONSTRAINT invoice_amounts_ck CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0)
);

CREATE TABLE enterprise_migration.invoice_line (
    invoice_line_id bigint NOT NULL DEFAULT nextval('enterprise_migration.invoice_line_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description varchar(300) NOT NULL,
    quantity numeric(16,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_pk PRIMARY KEY (invoice_line_id),
    CONSTRAINT invoice_line_invoice_number_uq UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_invoice_fk FOREIGN KEY (invoice_id)
        REFERENCES enterprise_migration.invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_line_product_fk FOREIGN KEY (product_id)
        REFERENCES enterprise_migration.product (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_line_number_ck CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_ck CHECK (quantity > 0),
    CONSTRAINT invoice_line_price_ck CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_ck CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_ck CHECK (tax_amount >= 0)
);

CREATE TABLE enterprise_migration.payment_transaction (
    payment_transaction_id bigint NOT NULL DEFAULT nextval('enterprise_migration.payment_transaction_id_seq'),
    invoice_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    transaction_reference varchar(100) NOT NULL,
    payment_method varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    provider_response text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_pk PRIMARY KEY (payment_transaction_id),
    CONSTRAINT payment_transaction_reference_uq UNIQUE (transaction_reference),
    CONSTRAINT payment_transaction_invoice_fk FOREIGN KEY (invoice_id)
        REFERENCES enterprise_migration.invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transaction_customer_fk FOREIGN KEY (customer_id)
        REFERENCES enterprise_migration.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transaction_method_ck CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'check', 'other')),
    CONSTRAINT payment_transaction_status_ck CHECK (transaction_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT payment_transaction_amount_ck CHECK (amount > 0)
);

CREATE TABLE enterprise_migration.audit_event (
    audit_event_id bigint NOT NULL DEFAULT nextval('enterprise_migration.audit_event_id_seq'),
    organization_id bigint,
    employee_id bigint,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    action_name varchar(40) NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    client_application varchar(160),
    event_details text,
    CONSTRAINT audit_event_pk PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_event_organization_fk FOREIGN KEY (organization_id)
        REFERENCES enterprise_migration.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_event_employee_fk FOREIGN KEY (employee_id)
        REFERENCES enterprise_migration.employee (employee_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_event_action_ck CHECK (action_name IN ('insert', 'update', 'delete', 'login', 'logout', 'export'))
);

CREATE INDEX organization_active_idx
    ON enterprise_migration.organization (active, display_name);

CREATE INDEX department_organization_active_idx
    ON enterprise_migration.department (organization_id, active, department_name);

CREATE INDEX employee_department_status_idx
    ON enterprise_migration.employee (department_id, employment_status, last_name, first_name);

CREATE INDEX employee_email_lower_idx
    ON enterprise_migration.employee (lower(work_email));

CREATE INDEX customer_organization_status_idx
    ON enterprise_migration.customer (organization_id, customer_status, legal_name);

CREATE INDEX customer_email_lower_idx
    ON enterprise_migration.customer (lower(email));

CREATE INDEX product_organization_category_idx
    ON enterprise_migration.product (organization_id, category_id, active);

CREATE INDEX product_name_lower_idx
    ON enterprise_migration.product (lower(product_name));

CREATE INDEX invoice_customer_status_idx
    ON enterprise_migration.invoice (customer_id, invoice_status, issued_on DESC);

CREATE INDEX invoice_due_date_idx
    ON enterprise_migration.invoice (due_on, invoice_status);

CREATE INDEX invoice_line_product_idx
    ON enterprise_migration.invoice_line (product_id, invoice_id);

CREATE INDEX payment_invoice_status_idx
    ON enterprise_migration.payment_transaction (invoice_id, transaction_status, processed_at);

CREATE INDEX audit_entity_timestamp_idx
    ON enterprise_migration.audit_event (entity_name, entity_identifier, event_timestamp DESC);

REVOKE ALL ON SCHEMA enterprise_migration FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA enterprise_migration FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise_migration FROM PUBLIC;

GRANT USAGE ON SCHEMA enterprise_migration TO enterprise_readonly;
GRANT USAGE ON SCHEMA enterprise_migration TO enterprise_writer;
GRANT USAGE ON SCHEMA enterprise_migration TO enterprise_auditor;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise_migration TO enterprise_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA enterprise_migration TO enterprise_writer;
GRANT SELECT ON enterprise_migration.audit_event TO enterprise_auditor;
GRANT INSERT ON enterprise_migration.audit_event TO enterprise_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_migration TO enterprise_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_migration TO enterprise_auditor;

GRANT SELECT ON enterprise_migration.organization TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.department TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.employee TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.customer TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.invoice TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.payment_transaction TO enterprise_auditor;

REVOKE DELETE ON ALL TABLES IN SCHEMA enterprise_migration FROM enterprise_writer;
REVOKE UPDATE, DELETE ON enterprise_migration.audit_event FROM enterprise_auditor;
REVOKE INSERT, UPDATE, DELETE ON enterprise_migration.organization FROM enterprise_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_migration.department FROM enterprise_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_migration.employee FROM enterprise_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_migration.customer FROM enterprise_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_migration.invoice FROM enterprise_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_migration.payment_transaction FROM enterprise_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_migration.audit_event FROM enterprise_readonly;

GRANT SELECT ON enterprise_migration.address TO enterprise_readonly;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.address TO enterprise_writer;
GRANT SELECT ON enterprise_migration.category TO enterprise_readonly;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.category TO enterprise_writer;
GRANT SELECT ON enterprise_migration.product TO enterprise_readonly;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.product TO enterprise_writer;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.product_category_assignment TO enterprise_writer;
GRANT SELECT ON enterprise_migration.product_category_assignment TO enterprise_readonly;