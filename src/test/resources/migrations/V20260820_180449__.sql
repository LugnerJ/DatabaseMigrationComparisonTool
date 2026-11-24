DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS warehouse_manager;
DROP USER IF EXISTS sales_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER warehouse_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(10, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address_line1 VARCHAR(100) NOT NULL,
    address_line2 VARCHAR(100),
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(50) NOT NULL,
    credit_limit NUMERIC(10, 2) NOT NULL DEFAULT 1000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    sku VARCHAR(50) UNIQUE NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    warehouse_location VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER NOT NULL,
    last_counted_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    batch_number VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    shipping_fee NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    taxes NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address VARCHAR(100) NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(50) NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON products, inventory, categories TO warehouse_manager;
GRANT SELECT ON customers, orders, order_items, products, categories TO sales_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ALTER COLUMN middle_name DROP NOT NULL;

ALTER TABLE customers ADD COLUMN loyalty_tier VARCHAR(20) DEFAULT 'Standard';
ALTER TABLE customers ALTER COLUMN loyalty_tier SET NOT NULL;

ALTER TABLE products ADD COLUMN last_supplier VARCHAR(100);
ALTER TABLE products ALTER COLUMN last_supplier DROP NOT NULL;

ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ALTER COLUMN internal_notes DROP NOT NULL;

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Alice', 'Smith', 'alice.smith@example.com', 75000.00, 'Management');

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Bob', 'Jones', 'bob.jones@example.com', 55000.00, 'Warehouse');

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Electronic devices and accessories');

INSERT INTO categories (category_name, description) 
VALUES ('Hardware', 'Tools and construction hardware');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, sku, weight_kg) 
VALUES ('Wireless Mouse', 1, 29.99, 150, 'ELEC-WM-001', 0.250);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, sku, weight_kg) 
VALUES ('Mechanical Keyboard', 1, 89.99, 75, 'ELEC-MK-002', 0.950);

INSERT INTO customers (contact_first_name, contact_last_name, email, address_line1, city, postal_code, country) 
VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', '123 Main St', 'Metropolis', '12345', 'USA');

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, batch_number) 
VALUES (1, 'WH-A-01', 150, 'BATCH-2023-01');

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, batch_number) 
VALUES (2, 'WH-A-02', 75, 'BATCH-2023-02');

INSERT INTO orders (customer_id, employee_id, total_amount, shipping_address, shipping_city, shipping_country) 
VALUES (1, 2, 119.98, '123 Main St', 'Metropolis', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, line_total) 
VALUES (1, 1, 29.99, 1, 29.99);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, line_total) 
VALUES (1, 2, 89.99, 1, 89.99);

INSERT INTO audit_logs (table_name, operation, record_id, performed_by, details) 
VALUES ('orders', 'INSERT', 1, 'migration_admin', 'Initial migration seeding');