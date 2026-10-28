DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP ROLE IF EXISTS read_only_user;
DROP ROLE IF EXISTS write_user;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analytics_user;

CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_purchase_date TIMESTAMP,
    total_spent NUMERIC(12, 2) DEFAULT 0.00,
    customer_status VARCHAR(50) DEFAULT 'active' CHECK (customer_status IN ('active', 'inactive', 'suspended', 'vip'))
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    hire_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    salary NUMERIC(10, 2) NOT NULL,
    position VARCHAR(100) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'active' CHECK (employment_status IN ('active', 'on_leave', 'terminated', 'contract')),
    performance_rating NUMERIC(3, 2) DEFAULT 0.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0),
    cost_price NUMERIC(10, 2) NOT NULL CHECK (cost_price > 0),
    sku VARCHAR(50) UNIQUE NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_available BOOLEAN DEFAULT TRUE,
    supplier_rating NUMERIC(3, 2) DEFAULT 5.00
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    quantity_reserved INTEGER NOT NULL DEFAULT 0 CHECK (quantity_reserved >= 0),
    reorder_level INTEGER NOT NULL DEFAULT 10 CHECK (reorder_level > 0),
    last_count_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    stock_status VARCHAR(50) DEFAULT 'sufficient' CHECK (stock_status IN ('sufficient', 'low', 'critical', 'overstocked')),
    UNIQUE(product_id, warehouse_location)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    delivery_date TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'pending' CHECK (order_status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled', 'returned')),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (tax_amount >= 0),
    discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (discount_amount >= 0),
    shipping_cost NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (shipping_cost >= 0),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0),
    line_total NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (line_total >= 0),
    discount_percent NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount_percent >= 0 AND discount_percent <= 100)
);

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT USAGE ON SCHEMA public TO write_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT USAGE ON SCHEMA public TO analytics_user;

GRANT SELECT ON customers TO read_only_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON products TO read_only_user;
GRANT SELECT ON inventory TO read_only_user;
GRANT SELECT ON orders TO read_only_user;
GRANT SELECT ON order_items TO read_only_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO write_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO write_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO write_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO write_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO write_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO write_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_user;
GRANT SELECT ON customers TO admin_user;
GRANT SELECT ON departments TO admin_user;
GRANT SELECT ON employees TO admin_user;
GRANT SELECT ON products TO admin_user;
GRANT SELECT ON inventory TO admin_user;
GRANT SELECT ON orders TO admin_user;
GRANT SELECT ON order_items TO admin_user;
GRANT INSERT, UPDATE, DELETE ON customers TO admin_user;
GRANT INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT INSERT, UPDATE, DELETE ON products TO admin_user;
GRANT INSERT, UPDATE, DELETE ON inventory TO admin_user;
GRANT INSERT, UPDATE, DELETE ON orders TO admin_user;
GRANT INSERT, UPDATE, DELETE ON order_items TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO admin_user;

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_registration_date ON customers(registration_date);
CREATE INDEX idx_customers_status ON customers(customer_status);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_products_department_id ON products(department_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_inventory_warehouse_location ON inventory(warehouse_location);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_order_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);