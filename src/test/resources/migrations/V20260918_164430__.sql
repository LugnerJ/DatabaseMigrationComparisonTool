DROP TABLE IF EXISTS audit_events RESTRICT;
DROP TABLE IF EXISTS support_messages RESTRICT;
DROP TABLE IF EXISTS support_tickets RESTRICT;
DROP TABLE IF EXISTS inventory_movements RESTRICT;
DROP TABLE IF EXISTS inventory_items RESTRICT;
DROP TABLE IF EXISTS product_categories RESTRICT;
DROP TABLE IF EXISTS customer_addresses RESTRICT;
DROP TABLE IF EXISTS customers RESTRICT;
DROP TABLE IF EXISTS employees RESTRICT;
DROP TABLE IF EXISTS departments RESTRICT;

DROP SEQUENCE IF EXISTS audit_events_event_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS support_messages_message_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS support_tickets_ticket_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS inventory_movements_movement_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS inventory_items_item_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS product_categories_category_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS customer_addresses_address_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS customers_customer_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS employees_employee_id_seq RESTRICT;
DROP SEQUENCE IF EXISTS departments_department_id_seq RESTRICT;

DROP ROLE IF EXISTS migration_app_owner;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_support_user;

CREATE USER migration_app_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER migration_app_writer
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER migration_app_reader
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER migration_support_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE TABLE departments
(
    department_id bigint PRIMARY KEY,
    department_code varchar(32) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    description text,
    budget_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT departments_budget_nonnegative
        CHECK (budget_amount >= 0.00),
    CONSTRAINT departments_code_format
        CHECK (department_code ~ '^[A-Z][A-Z0-9_]{2,31}$'),
    CONSTRAINT departments_name_not_blank
        CHECK (length(btrim(department_name)) >= 2)
);

CREATE TABLE employees
(
    employee_id bigint PRIMARY KEY,
    department_id bigint NOT NULL,
    employee_number varchar(32) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    job_title varchar(160) NOT NULL,
    annual_salary numeric(14,2) NOT NULL,
    employment_status varchar(24) NOT NULL DEFAULT 'active',
    hired_at date NOT NULL DEFAULT current_date,
    terminated_at date,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT employees_department_fk
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT employees_salary_positive
        CHECK (annual_salary > 0.00),
    CONSTRAINT employees_status_valid
        CHECK (employment_status IN ('active', 'leave', 'terminated')),
    CONSTRAINT employees_termination_consistent
        CHECK (terminated_at IS NULL OR terminated_at >= hired_at),
    CONSTRAINT employees_email_format
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE customers
(
    customer_id bigint PRIMARY KEY,
    customer_number varchar(32) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    company_name varchar(200),
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    preferred_contact_method varchar(24) NOT NULL DEFAULT 'email',
    registered_at timestamptz NOT NULL DEFAULT current_timestamp,
    last_contacted_at timestamptz,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0.00),
    CONSTRAINT customers_contact_method_valid
        CHECK (preferred_contact_method IN ('email', 'phone', 'mail')),
    CONSTRAINT customers_email_format
        CHECK (position('@' IN email_address) > 1),
    CONSTRAINT customers_name_not_blank
        CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0)
);

CREATE TABLE customer_addresses
(
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(24) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL DEFAULT 'US',
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_addresses_country_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_addresses_postal_not_blank
        CHECK (length(btrim(postal_code)) > 0)
);

CREATE TABLE product_categories
(
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(32) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL UNIQUE,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES product_categories(category_id),
    CONSTRAINT product_categories_order_nonnegative
        CHECK (display_order >= 0),
    CONSTRAINT product_categories_code_format
        CHECK (category_code ~ '^[A-Z0-9_-]{2,32}$')
);

CREATE TABLE inventory_items
(
    item_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(64) NOT NULL UNIQUE,
    item_name varchar(200) NOT NULL,
    item_description text,
    unit_price numeric(14,2) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    unit_of_measure varchar(24) NOT NULL DEFAULT 'each',
    is_discontinued boolean NOT NULL DEFAULT false,
    supplier_reference varchar(120),
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT inventory_items_category_fk
        FOREIGN KEY (category_id) REFERENCES product_categories(category_id),
    CONSTRAINT inventory_items_price_positive
        CHECK (unit_price >= 0.00),
    CONSTRAINT inventory_items_quantity_nonnegative
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_items_reorder_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT inventory_items_name_not_blank
        CHECK (length(btrim(item_name)) >= 2)
);

CREATE TABLE inventory_movements
(
    movement_id bigint PRIMARY KEY,
    item_id bigint NOT NULL,
    employee_id bigint NOT NULL,
    movement_type varchar(24) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(80),
    movement_reason text,
    occurred_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT inventory_movements_item_fk
        FOREIGN KEY (item_id) REFERENCES inventory_items(item_id),
    CONSTRAINT inventory_movements_employee_fk
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT inventory_movements_type_valid
        CHECK (movement_type IN ('receipt', 'sale', 'adjustment', 'return', 'transfer')),
    CONSTRAINT inventory_movements_quantity_positive
        CHECK (quantity > 0)
);

CREATE TABLE support_tickets
(
    ticket_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    assigned_employee_id bigint,
    ticket_number varchar(40) NOT NULL UNIQUE,
    subject varchar(240) NOT NULL,
    ticket_description text NOT NULL,
    priority varchar(16) NOT NULL DEFAULT 'normal',
    ticket_status varchar(24) NOT NULL DEFAULT 'open',
    opened_at timestamptz NOT NULL DEFAULT current_timestamp,
    resolved_at timestamptz,
    resolution_summary text,
    CONSTRAINT support_tickets_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT support_tickets_employee_fk
        FOREIGN KEY (assigned_employee_id) REFERENCES employees(employee_id),
    CONSTRAINT support_tickets_priority_valid
        CHECK (priority IN ('low', 'normal', 'high', 'urgent')),
    CONSTRAINT support_tickets_status_valid
        CHECK (ticket_status IN ('open', 'pending', 'resolved', 'closed')),
    CONSTRAINT support_tickets_resolution_consistent
        CHECK (resolved_at IS NULL OR resolved_at >= opened_at),
    CONSTRAINT support_tickets_subject_not_blank
        CHECK (length(btrim(subject)) >= 3)
);

CREATE TABLE support_messages
(
    message_id bigint PRIMARY KEY,
    ticket_id bigint NOT NULL,
    employee_id bigint,
    customer_id bigint,
    message_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    sent_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT support_messages_ticket_fk
        FOREIGN KEY (ticket_id) REFERENCES support_tickets(ticket_id),
    CONSTRAINT support_messages_employee_fk
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT support_messages_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT support_messages_author_present
        CHECK (employee_id IS NOT NULL OR customer_id IS NOT NULL),
    CONSTRAINT support_messages_body_not_blank
        CHECK (length(btrim(message_body)) > 0)
);

CREATE TABLE audit_events
(
    event_id bigint PRIMARY KEY,
    event_name varchar(120) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    actor_user varchar(128) NOT NULL DEFAULT current_user,
    event_details text,
    occurred_at timestamptz NOT NULL DEFAULT current_timestamp,
    client_address varchar(64),
    CONSTRAINT audit_events_name_not_blank
        CHECK (length(btrim(event_name)) > 0),
    CONSTRAINT audit_events_entity_not_blank
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE INDEX departments_active_name_idx
    ON departments (is_active, department_name);

CREATE INDEX employees_department_status_idx
    ON employees (department_id, employment_status);

CREATE INDEX customers_status_registered_idx
    ON customers (customer_status, registered_at);

CREATE INDEX customer_addresses_customer_type_idx
    ON customer_addresses (customer_id, address_type);

CREATE INDEX product_categories_parent_order_idx
    ON product_categories (parent_category_id, display_order);

CREATE INDEX inventory_items_category_active_idx
    ON inventory_items (category_id, is_discontinued);

CREATE INDEX inventory_movements_item_time_idx
    ON inventory_movements (item_id, occurred_at DESC);

CREATE INDEX support_tickets_customer_status_idx
    ON support_tickets (customer_id, ticket_status, opened_at DESC);

CREATE INDEX support_tickets_assignee_priority_idx
    ON support_tickets (assigned_employee_id, priority, opened_at DESC);

CREATE INDEX support_messages_ticket_time_idx
    ON support_messages (ticket_id, sent_at);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO migration_app_owner;
GRANT USAGE ON SCHEMA public TO migration_app_writer;
GRANT USAGE ON SCHEMA public TO migration_app_reader;
GRANT USAGE ON SCHEMA public TO migration_support_user;

GRANT ALL PRIVILEGES ON TABLE departments TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE customers TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE product_categories TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE inventory_items TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE inventory_movements TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE support_tickets TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE support_messages TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO migration_app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE support_tickets TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE support_messages TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_events TO migration_app_writer;
GRANT SELECT ON TABLE departments TO migration_app_writer;
GRANT SELECT ON TABLE employees TO migration_app_writer;
GRANT SELECT ON TABLE product_categories TO migration_app_writer;
GRANT SELECT ON TABLE inventory_items TO migration_app_writer;
GRANT SELECT ON TABLE inventory_movements TO migration_app_writer;

GRANT SELECT ON TABLE departments TO migration_app_reader;
GRANT SELECT ON TABLE employees TO migration_app_reader;
GRANT SELECT ON TABLE customers TO migration_app_reader;
GRANT SELECT ON TABLE customer_addresses TO migration_app_reader;
GRANT SELECT ON TABLE product_categories TO migration_app_reader;
GRANT SELECT ON TABLE inventory_items TO migration_app_reader;
GRANT SELECT ON TABLE inventory_movements TO migration_app_reader;
GRANT SELECT ON TABLE support_tickets TO migration_app_reader;
GRANT SELECT ON TABLE support_messages TO migration_app_reader;
GRANT SELECT ON TABLE audit_events TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE support_tickets TO migration_support_user;
GRANT SELECT, INSERT, UPDATE ON TABLE support_messages TO migration_support_user;
GRANT SELECT ON TABLE customers TO migration_support_user;
GRANT SELECT ON TABLE customer_addresses TO migration_support_user;
GRANT SELECT ON TABLE employees TO migration_support_user;
GRANT SELECT ON TABLE departments TO migration_support_user;

REVOKE DELETE ON TABLE customers FROM migration_app_writer;
REVOKE DELETE ON TABLE customer_addresses FROM migration_app_writer;
REVOKE DELETE ON TABLE support_tickets FROM migration_app_writer;
REVOKE DELETE ON TABLE support_messages FROM migration_app_writer;
REVOKE DELETE ON TABLE audit_events FROM migration_app_writer;

REVOKE UPDATE ON TABLE audit_events FROM migration_support_user;
REVOKE DELETE ON TABLE support_tickets FROM migration_support_user;
REVOKE DELETE ON TABLE support_messages FROM migration_support_user;