DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS employee;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE department (
    department_id bigint PRIMARY KEY,
    department_code varchar(30) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    description text,
    active boolean NOT NULL DEFAULT true,
    budget numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT department_budget_nonnegative CHECK (budget >= 0),
    CONSTRAINT department_code_not_blank CHECK (length(btrim(department_code)) > 0),
    CONSTRAINT department_name_not_blank CHECK (length(btrim(department_name)) > 0)
);

CREATE TABLE employee (
    employee_id bigint PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES department (department_id),
    employee_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    job_title varchar(160) NOT NULL,
    salary numeric(18,2) NOT NULL DEFAULT 0,
    hired_on date NOT NULL,
    terminated_on date,
    is_manager boolean NOT NULL DEFAULT false,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employee_salary_nonnegative CHECK (salary >= 0),
    CONSTRAINT employee_dates_valid CHECK (terminated_on IS NULL OR terminated_on >= hired_on),
    CONSTRAINT employee_first_name_not_blank CHECK (length(btrim(first_name)) > 0),
    CONSTRAINT employee_last_name_not_blank CHECK (length(btrim(last_name)) > 0)
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(220) NOT NULL,
    display_name varchar(220) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    tax_identifier varchar(80),
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_valid CHECK (status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customer_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customer_legal_name_not_blank CHECK (length(btrim(legal_name)) > 0),
    CONSTRAINT customer_display_name_not_blank CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    address_type varchar(30) NOT NULL,
    address_line_1 varchar(220) NOT NULL,
    address_line_2 varchar(220),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_address_line_not_blank CHECK (length(btrim(address_line_1)) > 0),
    CONSTRAINT customer_address_city_not_blank CHECK (length(btrim(city)) > 0)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(30) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_1 varchar(220) NOT NULL,
    address_line_2 varchar(220),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_name_not_blank CHECK (length(btrim(warehouse_name)) > 0)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(220) NOT NULL,
    product_description text,
    category varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL DEFAULT 0,
    weight_kg numeric(12,3),
    active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT product_weight_nonnegative CHECK (weight_kg IS NULL OR weight_kg >= 0),
    CONSTRAINT product_name_not_blank CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE customer_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id),
    sales_employee_id bigint REFERENCES employee (employee_id),
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_by date,
    shipped_at timestamptz,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    CONSTRAINT customer_order_status_valid CHECK (order_status IN ('pending', 'confirmed', 'allocated', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_order_amounts_nonnegative CHECK (
        subtotal >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT customer_order_required_date_valid CHECK (required_by IS NULL OR required_by >= ordered_at::date)
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unallocated',
    CONSTRAINT order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_item_line_total_nonnegative CHECK (line_total >= 0),
    CONSTRAINT order_item_status_valid CHECK (fulfillment_status IN ('unallocated', 'allocated', 'backordered', 'fulfilled', 'cancelled'))
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id),
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'prepared',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0,
    shipping_notes text,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('prepared', 'in_transit', 'delivered', 'returned', 'cancelled')),
    CONSTRAINT shipment_shipping_cost_nonnegative CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_delivery_date_valid CHECK (delivered_at IS NULL OR shipped_at IS NOT NULL AND delivered_at >= shipped_at)
);

CREATE TABLE payment (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    payment_reference varchar(100) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    authorized_at timestamptz,
    captured_at timestamptz,
    refunded_at timestamptz,
    provider_response json,
    CONSTRAINT payment_method_valid CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')),
    CONSTRAINT payment_status_valid CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_amount_positive CHECK (amount > 0),
    CONSTRAINT payment_capture_date_valid CHECK (captured_at IS NULL OR authorized_at IS NOT NULL AND captured_at >= authorized_at)
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'issued',
    issued_on date NOT NULL DEFAULT CURRENT_DATE,
    due_on date NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    balance_due numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    billing_snapshot json,
    CONSTRAINT invoice_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'overdue', 'voided')),
    CONSTRAINT invoice_dates_valid CHECK (due_on >= issued_on),
    CONSTRAINT invoice_amounts_nonnegative CHECK (
        subtotal >= 0
        AND tax_amount >= 0
        AND total_amount >= 0
        AND amount_paid >= 0
        AND balance_due >= 0
    )
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice (invoice_id),
    product_id bigint REFERENCES product (product_id),
    description varchar(300) NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT invoice_line_quantity_positive CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT invoice_line_total_nonnegative CHECK (line_total >= 0),
    CONSTRAINT invoice_line_description_not_blank CHECK (length(btrim(description)) > 0)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_key varchar(160) NOT NULL,
    action_name varchar(40) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values json,
    new_values json,
    request_identifier varchar(120),
    client_address text,
    CONSTRAINT audit_entity_name_not_blank CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_action_valid CHECK (action_name IN ('insert', 'update', 'delete', 'restore', 'login', 'export'))
);

CREATE TABLE application_setting (
    setting_key varchar(160) PRIMARY KEY,
    setting_value text NOT NULL,
    setting_type varchar(30) NOT NULL DEFAULT 'text',
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    modified_by varchar(160) NOT NULL,
    modified_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_type_valid CHECK (setting_type IN ('text', 'integer', 'numeric', 'boolean', 'json')),
    CONSTRAINT application_setting_key_not_blank CHECK (length(btrim(setting_key)) > 0)
);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_id, order_status, ordered_at);

CREATE INDEX customer_order_warehouse_date_idx
    ON customer_order (warehouse_id, ordered_at);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX payment_customer_status_idx
    ON payment (customer_id, payment_status, authorized_at);

CREATE INDEX invoice_customer_due_date_idx
    ON invoice (customer_id, due_on, invoice_status);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_key, event_time);

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    department,
    employee,
    customer,
    customer_address,
    warehouse,
    product,
    customer_order,
    order_item,
    shipment,
    payment,
    invoice,
    invoice_line,
    audit_event,
    application_setting
TO application_writer;

GRANT SELECT ON
    department,
    employee,
    customer,
    customer_address,
    warehouse,
    product,
    customer_order,
    order_item,
    shipment,
    payment,
    invoice,
    invoice_line,
    audit_event,
    application_setting
TO reporting_reader;

GRANT ALL PRIVILEGES ON
    department,
    employee,
    customer,
    customer_address,
    warehouse,
    product,
    customer_order,
    order_item,
    shipment,
    payment,
    invoice,
    invoice_line,
    audit_event,
    application_setting
TO migration_owner;

GRANT SELECT ON
    customer,
    customer_order,
    order_item,
    product,
    invoice,
    invoice_line,
    payment
TO reporting_reader;

GRANT INSERT ON audit_event TO application_writer;

GRANT UPDATE (
    order_status,
    required_by,
    shipped_at,
    notes
) ON customer_order TO application_writer;

GRANT UPDATE (
    payment_status,
    authorized_at,
    captured_at,
    refunded_at,
    provider_response
) ON payment TO application_writer;

GRANT UPDATE (
    invoice_status,
    amount_paid,
    balance_due
) ON invoice TO application_writer;

GRANT application_writer TO migration_owner;
GRANT reporting_reader TO migration_owner;