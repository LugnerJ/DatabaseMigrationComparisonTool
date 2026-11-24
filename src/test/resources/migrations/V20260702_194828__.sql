-- Cleanup existing ecommerce schema and related objects
DROP SCHEMA IF EXISTS ecommerce CASCADE;

-- Cleanup existing roles/users to ensure idempotent execution
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS analytics_user;

-- Recreate application roles for reporting, core application, and analytics
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Create dedicated ecommerce schema
CREATE SCHEMA ecommerce;

-- Table: audit_logs captures system events and operations history
CREATE TABLE ecommerce.audit_logs (
    id SERIAL PRIMARY KEY,
    event_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    user_name TEXT NOT NULL,
    operation TEXT NOT NULL,
    object_type TEXT NOT NULL,
    object_id INTEGER,
    details TEXT
);

-- Table: users stores application user account details
CREATE TABLE ecommerce.users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    active BOOLEAN NOT NULL DEFAULT TRUE
);

-- Table: roles defines available roles within the ecommerce context
CREATE TABLE ecommerce.roles (
    id SERIAL PRIMARY KEY,
    role_name TEXT UNIQUE NOT NULL,
    description TEXT
);

-- Table: user_roles maps users to their assigned roles, ensuring uniqueness
CREATE TABLE ecommerce.user_roles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    role_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES ecommerce.users(id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES ecommerce.roles(id) ON DELETE CASCADE,
    UNIQUE (user_id, role_id)
);

-- Table: addresses holds shipping and billing addresses for users
CREATE TABLE ecommerce.addresses (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    street TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    postal_code TEXT NOT NULL,
    country TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES ecommerce.users(id) ON DELETE CASCADE
);

-- Table: products catalogs the items available for purchase
CREATE TABLE ecommerce.products (
    id SERIAL PRIMARY KEY,
    sku TEXT UNIQUE NOT NULL,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Table: suppliers tracks external suppliers and their contact information
CREATE TABLE ecommerce.suppliers (
    id SERIAL PRIMARY KEY,
    supplier_name TEXT NOT NULL,
    contact_name TEXT,
    contact_email TEXT,
    phone TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Table: inventory monitors stock levels for each product
CREATE TABLE ecommerce.inventory (
    id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 0,
    min_threshold INTEGER NOT NULL DEFAULT 0,
    last_updated TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    FOREIGN KEY (product_id) REFERENCES ecommerce.products(id) ON DELETE CASCADE,
    UNIQUE (product_id)
);

-- Table: orders records high-level order information
CREATE TABLE ecommerce.orders (
    id SERIAL PRIMARY KEY,
    order_number TEXT UNIQUE NOT NULL,
    user_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    status TEXT NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES ecommerce.users(id) ON DELETE CASCADE
);

-- Table: order_items captures individual items within an order
CREATE TABLE ecommerce.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    total_price NUMERIC(12,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES ecommerce.orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES ecommerce.products(id) ON DELETE RESTRICT
);

-- Table: invoices ties billing documents to orders and addresses
CREATE TABLE ecommerce.invoices (
    id SERIAL PRIMARY KEY,
    invoice_number TEXT UNIQUE NOT NULL,
    order_id INTEGER NOT NULL,
    billing_address_id INTEGER NOT NULL,
    due_date DATE,
    paid_date DATE,
    amount_due NUMERIC(12,2) NOT NULL,
    status TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    FOREIGN KEY (order_id) REFERENCES ecommerce.orders(id) ON DELETE CASCADE,
    FOREIGN KEY (billing_address_id) REFERENCES ecommerce.addresses(id) ON DELETE RESTRICT
);

-- Table: payment_transactions stores financial transaction records
CREATE TABLE ecommerce.payment_transactions (
    id SERIAL PRIMARY KEY,
    invoice_id INTEGER NOT NULL,
    transaction_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    amount NUMERIC(12,2) NOT NULL,
    payment_method TEXT NOT NULL,
    status TEXT NOT NULL,
    reference TEXT,
    FOREIGN KEY (invoice_id) REFERENCES ecommerce.invoices(id) ON DELETE CASCADE
);

-- Custom sequence for specialized identifiers
DROP SEQUENCE IF EXISTS ecommerce.custom_sequence;
CREATE SEQUENCE ecommerce.custom_sequence
    START 1000
    INCREMENT 1
    MINVALUE 1000
    MAXVALUE 999999;

-- Table: custom_items uses the custom_sequence for its primary key
DROP TABLE IF EXISTS ecommerce.custom_items;
CREATE TABLE ecommerce.custom_items (
    id INTEGER PRIMARY KEY DEFAULT nextval('ecommerce.custom_sequence'),
    name TEXT NOT NULL,
    value TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT clock_timestamp()
);

-- Indexes to optimize common lookups and constraints
CREATE INDEX idx_users_username ON ecommerce.users(username);
CREATE INDEX idx_orders_order_number ON ecommerce.orders(order_number);
CREATE INDEX idx_products_sku ON ecommerce.products(sku);
CREATE INDEX idx_invoice_number ON ecommerce.invoices(invoice_number) WHERE status = 'OPEN';

-- Descriptive comments for documentation purposes
COMMENT ON TABLE ecommerce.users IS 'Table storing application users';
COMMENT ON TABLE ecommerce.roles IS 'Table defining roles available in the ecommerce system';
COMMENT ON COLUMN ecommerce.users.email IS 'Unique email address assigned to each user account';
COMMENT ON COLUMN ecommerce.products.price IS 'Retail price for the product in standard currency units';
COMMENT ON TABLE ecommerce.orders IS 'Orders placed by users with status and totals';
COMMENT ON TABLE ecommerce.invoices IS 'Invoices generated based on approved orders';
COMMENT ON TABLE ecommerce.payment_transactions IS 'Records of each payment attempt and its result';

-- Grant appropriate privileges to each application role
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce.audit_logs TO app_user;
GRANT SELECT, INSERT ON ecommerce.users TO app_user;
GRANT SELECT (id, username, active) ON ecommerce.users TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce.roles TO app_user;
GRANT SELECT, INSERT ON ecommerce.user_roles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce.addresses TO app_user;
GRANT SELECT ON ecommerce.addresses TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce.products TO app_user;
GRANT SELECT ON ecommerce.products TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce.suppliers TO app_user;
GRANT SELECT ON ecommerce.suppliers TO reporting_user;
GRANT SELECT ON ecommerce.inventory TO reporting_user;
GRANT SELECT, UPDATE (quantity, last_updated) ON ecommerce.inventory TO app_user;
GRANT SELECT ON ecommerce.orders TO reporting_user;
GRANT SELECT, UPDATE (status, total_amount) ON ecommerce.orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce.order_items TO app_user;
GRANT SELECT ON ecommerce.order_items TO reporting_user;
GRANT INSERT, UPDATE, DELETE ON ecommerce.invoices TO app_user;
GRANT SELECT ON ecommerce.invoices TO reporting_user;
REVOKE UPDATE ON ecommerce.invoices FROM app_user;
GRANT INSERT, UPDATE, DELETE ON ecommerce.payment_transactions TO app_user;
GRANT SELECT ON ecommerce.payment_transactions TO reporting_user;
GRANT SELECT, UPDATE ON SEQUENCE ecommerce.custom_sequence TO app_user;
GRANT SELECT ON SEQUENCE ecommerce.custom_sequence TO analytics_user;
GRANT ALL PRIVILEGES ON ecommerce.custom_items TO analytics_user;
GRANT USAGE ON SCHEMA ecommerce TO reporting_user, app_user, analytics_user;
GRANT CONNECT ON DATABASE postgres TO reporting_user, app_user, analytics_user;