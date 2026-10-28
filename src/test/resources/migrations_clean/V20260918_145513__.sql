DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse_stock;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS department;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE department (
    department_id bigint PRIMARY KEY,
    department_code varchar(30) NOT NULL UNIQUE,
    department_name varchar(120) NOT NULL,
    description text,
    budget_amount numeric(16,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT department_budget_nonnegative CHECK (budget_amount >= 0),
    CONSTRAINT department_code_format CHECK (department_code ~ '^[A-Z0-9_-]+$'),
    CONSTRAINT department_name_nonempty CHECK (length(btrim(department_name)) > 0)
);

CREATE TABLE employee (
    employee_id bigint PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES department (department_id),
    employee_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(80) NOT NULL,
    last_name varchar(80) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    phone_number varchar(40),
    job_title varchar(160) NOT NULL,
    employment_status varchar(20) NOT NULL DEFAULT 'active',
    salary_amount numeric(16,2) NOT NULL,
    hired_on date NOT NULL,
    terminated_on date,
    manager_employee_id bigint REFERENCES employee (employee_id),
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT employee_salary_positive CHECK (salary_amount >= 0),
    CONSTRAINT employee_status_valid CHECK (employment_status IN ('active', 'leave', 'terminated')),
    CONSTRAINT employee_dates_valid CHECK (terminated_on IS NULL OR terminated_on >= hired_on),
    CONSTRAINT employee_name_nonempty CHECK (
        length(btrim(first_name)) > 0
        AND length(btrim(last_name)) > 0
    )
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    customer_number varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    display_name varchar(200) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    tax_identifier varchar(80) UNIQUE,
    customer_status varchar(20) NOT NULL DEFAULT 'active',
    credit_limit numeric(16,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    created_by_employee_id bigint REFERENCES employee (employee_id),
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT customer_status_valid CHECK (customer_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customer_email_nonempty CHECK (length(btrim(email)) > 3),
    CONSTRAINT customer_name_nonempty CHECK (length(btrim(legal_name)) > 0)
);

CREATE TABLE customer_address (
    customer_address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    address_type varchar(20) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    state_region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT customer_address_type_valid CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_address_country_valid CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_line_nonempty CHECK (length(btrim(address_line_1)) > 0)
);

CREATE TABLE product_category (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint REFERENCES product_category (category_id),
    category_code varchar(40) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT product_category_name_nonempty CHECK (length(btrim(category_name)) > 0),
    CONSTRAINT product_category_not_self_parent CHECK (
        parent_category_id IS NULL OR parent_category_id <> category_id
    )
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES product_category (category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    product_description text,
    unit_of_measure varchar(30) NOT NULL DEFAULT 'unit',
    unit_price numeric(16,2) NOT NULL,
    cost_price numeric(16,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    reorder_level numeric(16,3) NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT product_prices_nonnegative CHECK (unit_price >= 0 AND cost_price >= 0),
    CONSTRAINT product_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_reorder_level_valid CHECK (reorder_level >= 0),
    CONSTRAINT product_name_nonempty CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_id bigint REFERENCES customer_address (customer_address_id),
    manager_employee_id bigint REFERENCES employee (employee_id),
    capacity_units numeric(18,3) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT warehouse_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_name_nonempty CHECK (length(btrim(warehouse_name)) > 0)
);

CREATE TABLE warehouse_stock (
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    quantity_on_hand numeric(18,3) NOT NULL DEFAULT 0,
    quantity_reserved numeric(18,3) NOT NULL DEFAULT 0,
    reorder_quantity numeric(18,3) NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    PRIMARY KEY (warehouse_id, product_id),
    CONSTRAINT warehouse_stock_quantities_valid CHECK (
        quantity_on_hand >= 0
        AND quantity_reserved >= 0
        AND reorder_quantity >= 0
        AND quantity_reserved <= quantity_on_hand
    )
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    invoice_number varchar(50) NOT NULL UNIQUE,
    invoice_status varchar(20) NOT NULL DEFAULT 'draft',
    invoice_date date NOT NULL DEFAULT current_date,
    due_date date NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0,
    total_amount numeric(16,2) NOT NULL DEFAULT 0,
    notes text,
    issued_by_employee_id bigint REFERENCES employee (employee_id),
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT invoice_status_valid CHECK (invoice_status IN ('draft', 'issued', 'paid', 'void', 'overdue')),
    CONSTRAINT invoice_dates_valid CHECK (due_date >= invoice_date),
    CONSTRAINT invoice_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
    )
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice (invoice_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    line_number integer NOT NULL,
    description varchar(300) NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(16,2) NOT NULL,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    line_total numeric(16,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_positive CHECK (quantity > 0),
    CONSTRAINT invoice_line_prices_nonnegative CHECK (
        unit_price >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND line_total >= 0
    ),
    CONSTRAINT invoice_line_description_nonempty CHECK (length(btrim(description)) > 0)
);

CREATE TABLE payment (
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice (invoice_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    payment_reference varchar(100) NOT NULL UNIQUE,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(20) NOT NULL DEFAULT 'pending',
    payment_date date NOT NULL DEFAULT current_date,
    amount numeric(16,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    received_by_employee_id bigint REFERENCES employee (employee_id),
    payment_notes text,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT payment_method_valid CHECK (payment_method IN ('cash', 'card', 'transfer', 'check', 'credit')),
    CONSTRAINT payment_status_valid CHECK (payment_status IN ('pending', 'confirmed', 'reversed', 'failed')),
    CONSTRAINT payment_amount_positive CHECK (amount > 0)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id),
    shipment_number varchar(60) NOT NULL UNIQUE,
    shipment_status varchar(25) NOT NULL DEFAULT 'pending',
    shipping_address_id bigint NOT NULL REFERENCES customer_address (customer_address_id),
    carrier_name varchar(120),
    tracking_number varchar(160) UNIQUE,
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(16,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipment_shipping_cost_nonnegative CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_delivery_dates_valid CHECK (
        delivered_at IS NULL OR shipped_at IS NOT NULL AND delivered_at >= shipped_at
    )
);

CREATE TABLE shipment_item (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment (shipment_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(16,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    UNIQUE (shipment_id, product_id),
    CONSTRAINT shipment_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT shipment_item_unit_price_nonnegative CHECK (unit_price >= 0)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(200) NOT NULL,
    event_type varchar(40) NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT current_timestamp,
    actor_employee_id bigint REFERENCES employee (employee_id),
    event_payload text,
    source_application varchar(120),
    CONSTRAINT audit_event_entity_nonempty CHECK (
        length(btrim(entity_name)) > 0
        AND length(btrim(entity_identifier)) > 0
    ),
    CONSTRAINT audit_event_type_nonempty CHECK (length(btrim(event_type)) > 0)
);

CREATE INDEX employee_department_idx ON employee (department_id);
CREATE INDEX employee_manager_idx ON employee (manager_employee_id);
CREATE INDEX customer_status_idx ON customer (customer_status);
CREATE INDEX customer_created_at_idx ON customer (created_at);
CREATE INDEX customer_address_customer_idx ON customer_address (customer_id);
CREATE INDEX product_category_parent_idx ON product_category (parent_category_id);
CREATE INDEX product_category_active_idx ON product_category (active);
CREATE INDEX product_category_product_name_idx ON product (product_name);
CREATE INDEX warehouse_manager_idx ON warehouse (manager_employee_id);
CREATE INDEX warehouse_stock_product_idx ON warehouse_stock (product_id);
CREATE INDEX invoice_customer_date_idx ON invoice (customer_id, invoice_date);
CREATE INDEX invoice_status_due_date_idx ON invoice (invoice_status, due_date);
CREATE INDEX invoice_line_product_idx ON invoice_line (product_id);
CREATE INDEX payment_invoice_idx ON payment (invoice_id);
CREATE INDEX payment_customer_date_idx ON payment (customer_id, payment_date);
CREATE INDEX shipment_customer_idx ON shipment (customer_id);
CREATE INDEX shipment_status_idx ON shipment (shipment_status);
CREATE INDEX shipment_tracking_idx ON shipment (tracking_number);
CREATE INDEX shipment_item_product_idx ON shipment_item (product_id);
CREATE INDEX audit_event_entity_idx ON audit_event (entity_name, entity_identifier);
CREATE INDEX audit_event_timestamp_idx ON audit_event (event_timestamp);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON department TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_category TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse_stock TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_line TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_item TO app_writer;
GRANT SELECT, INSERT ON audit_event TO app_writer;

GRANT SELECT ON department TO app_readonly;
GRANT SELECT ON employee TO app_readonly;
GRANT SELECT ON customer TO app_readonly;
GRANT SELECT ON customer_address TO app_readonly;
GRANT SELECT ON product_category TO app_readonly;
GRANT SELECT ON product TO app_readonly;
GRANT SELECT ON warehouse TO app_readonly;
GRANT SELECT ON warehouse_stock TO app_readonly;
GRANT SELECT ON invoice TO app_readonly;
GRANT SELECT ON invoice_line TO app_readonly;
GRANT SELECT ON payment TO app_readonly;
GRANT SELECT ON shipment TO app_readonly;
GRANT SELECT ON shipment_item TO app_readonly;
GRANT SELECT ON audit_event TO app_readonly;

ALTER TABLE department OWNER TO app_owner;
ALTER TABLE employee OWNER TO app_owner;
ALTER TABLE customer OWNER TO app_owner;
ALTER TABLE customer_address OWNER TO app_owner;
ALTER TABLE product_category OWNER TO app_owner;
ALTER TABLE product OWNER TO app_owner;
ALTER TABLE warehouse OWNER TO app_owner;
ALTER TABLE warehouse_stock OWNER TO app_owner;
ALTER TABLE invoice OWNER TO app_owner;
ALTER TABLE invoice_line OWNER TO app_owner;
ALTER TABLE payment OWNER TO app_owner;
ALTER TABLE shipment OWNER TO app_owner;
ALTER TABLE shipment_item OWNER TO app_owner;
ALTER TABLE audit_event OWNER TO app_owner;