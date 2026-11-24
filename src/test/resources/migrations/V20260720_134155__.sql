DROP DATABASE IF EXISTS migration_demo_db;
CREATE DATABASE migration_demo_db;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_info;

CREATE TABLE company_info (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL UNIQUE,
    headquarters_address TEXT,
    founded_year INTEGER CHECK (founded_year >= 1800 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
    total_employees INTEGER DEFAULT 0 CHECK (total_employees >= 0),
    annual_revenue NUMERIC(15,2) CHECK (annual_revenue >= 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES company_info(company_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    budget_allocation NUMERIC(12,2) CHECK (budget_allocation > 0),
    manager_notes TEXT,
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL CHECK (hire_date <= CURRENT_DATE),
    salary NUMERIC(10,2) CHECK (salary > 0),
    position_title VARCHAR(150),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    customer_email VARCHAR(255) UNIQUE NOT NULL,
    customer_phone VARCHAR(20),
    billing_address TEXT,
    shipping_address TEXT,
    country VARCHAR(100),
    postal_code VARCHAR(20),
    customer_type VARCHAR(50) DEFAULT 'RETAIL' CHECK (customer_type IN ('RETAIL', 'WHOLESALE', 'ENTERPRISE', 'PARTNER')),
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    credit_limit NUMERIC(12,2) DEFAULT 0 CHECK (credit_limit >= 0),
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES product_categories(category_id),
    category_name VARCHAR(255) NOT NULL UNIQUE,
    category_description TEXT,
    category_icon_path VARCHAR(500),
    display_order INTEGER DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES product_categories(category_id),
    product_name VARCHAR(255) NOT NULL UNIQUE,
    product_description TEXT,
    sku_code VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price > 0),
    cost_price NUMERIC(10,2) CHECK (cost_price > 0),
    quantity_in_stock INTEGER DEFAULT 0 CHECK (quantity_in_stock >= 0),
    reorder_level INTEGER DEFAULT 10 CHECK (reorder_level >= 0),
    weight_kg NUMERIC(8,3),
    dimensions_length_cm NUMERIC(8,2),
    dimensions_width_cm NUMERIC(8,2),
    dimensions_height_cm NUMERIC(8,2),
    manufacturer_name VARCHAR(255),
    warranty_months INTEGER CHECK (warranty_months >= 0),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_transactions (
    transaction_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    transaction_type VARCHAR(50) NOT NULL CHECK (transaction_type IN ('IN', 'OUT', 'ADJUSTMENT', 'RETURN', 'DAMAGE')),
    quantity_changed INTEGER NOT NULL CHECK (quantity_changed != 0),
    transaction_reference_number VARCHAR(100) NOT NULL UNIQUE,
    reason_for_transaction TEXT,
    transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    performed_by_employee_id INTEGER REFERENCES employees(employee_id),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_delivery_date DATE,
    actual_delivery_date DATE,
    order_status VARCHAR(50) DEFAULT 'PENDING' CHECK (order_status IN ('PENDING', 'CONFIRMED', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'RETURNED')),
    total_order_amount NUMERIC(12,2) CHECK (total_order_amount >= 0),
    tax_amount NUMERIC(10,2) DEFAULT 0 CHECK (tax_amount >= 0),
    discount_percentage NUMERIC(5,2) DEFAULT 0 CHECK (discount_percentage >= 0 AND discount_percentage <= 100),
    shipping_cost NUMERIC(10,2) DEFAULT 0 CHECK (shipping_cost >= 0),
    payment_method VARCHAR(50) CHECK (payment_method IN ('CREDIT_CARD', 'DEBIT_CARD', 'BANK_TRANSFER', 'CASH', 'DIGITAL_WALLET')),
    payment_status VARCHAR(50) DEFAULT 'UNPAID' CHECK (payment_status IN ('UNPAID', 'PAID', 'PARTIAL', 'REFUNDED')),
    delivery_address TEXT,
    special_instructions TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
    unit_price_at_purchase NUMERIC(10,2) NOT NULL CHECK (unit_price_at_purchase > 0),
    discount_applied_percentage NUMERIC(5,2) DEFAULT 0 CHECK (discount_applied_percentage >= 0 AND discount_applied_percentage <= 100),
    line_item_total NUMERIC(12,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    record_id INTEGER,
    operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    old_values TEXT,
    new_values TEXT,
    changed_by_user VARCHAR(255),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE migration_demo_db TO app_admin;
GRANT CONNECT ON DATABASE migration_demo_db TO app_user;
GRANT CONNECT ON DATABASE migration_demo_db TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_customers_email ON customers(customer_email);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku_code);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_transactions_product_id ON inventory_transactions(product_id);
CREATE INDEX idx_inventory_transactions_date ON inventory_transactions(transaction_date);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

INSERT INTO company_info (company_name, headquarters_address, founded_year, total_employees, annual_revenue, is_active) VALUES ('TechCorp International', '123 Innovation Drive, Silicon Valley, CA 94025', 2010, 5000, 250000000.00, TRUE);

INSERT INTO departments (company_id, department_name, department_code, budget_allocation, is_operational) VALUES (1, 'Software Development', 'SOFTDEV', 5000000.00, TRUE);
INSERT INTO departments (company_id, department_name, department_code, budget_allocation, is_operational) VALUES (1, 'Human Resources', 'HR', 2000000.00, TRUE);
INSERT INTO departments (company_id, department_name, department_code, budget_allocation, is_operational) VALUES (1, 'Sales and Marketing', 'SALES', 3500000.00, TRUE);

INSERT INTO employees (department_id, employee_first_name, employee_last_name, email_address, phone_number, hire_date, salary, position_title, employment_status) VALUES (1, 'John', 'Developer', 'john.dev@techcorp.com', '+1-555-0101', '2020-01-15', 95000.00, 'Senior Software Engineer', 'ACTIVE');
INSERT INTO employees (department_id, employee_first_name, employee_last_name, email_address, phone_number, hire_date, salary, position_title, employment_status) VALUES (2, 'Sarah', 'Manager', 'sarah.mgr@techcorp.com', '+1-555-0102', '2019-03-20', 85000.00, 'HR Manager', 'ACTIVE');
INSERT INTO employees (department_id, employee_first_name, employee_last_name, email_address, phone_number, hire_date, salary, position_title, employment_status) VALUES (3, 'Michael', 'Sales', 'michael.sales@techcorp.com', '+1-555-0103', '2021-06-10', 75000.00, 'Sales Representative', 'ACTIVE');

INSERT INTO product_categories (category_name, category_description, display_order, is_visible) VALUES ('Electronics', 'Electronic devices and components', 1, TRUE);
INSERT INTO product_categories (category_name, category_description, display_order, is_visible) VALUES ('Software', 'Software products and licenses', 2, TRUE);
INSERT INTO product_categories (category_name, category_description, display_order, is_visible) VALUES ('Services', 'Professional and consulting services', 3, TRUE);

INSERT INTO customers (customer_name, customer_email, customer_phone, country, customer_type, loyalty_points, credit_limit, is_verified) VALUES ('Acme Corporation', 'contact@acme.com', '+1-555-1001', 'United States', 'ENTERPRISE', 5000, 500000.00, TRUE);
INSERT INTO customers (customer_name, customer_email, customer_phone, country, customer_type, loyalty_points, credit_limit, is_verified) VALUES ('Global Enterprises Ltd', 'info@globalent.com', '+1-555-1002', 'Canada', 'WHOLESALE', 2500, 250000.00, TRUE);
INSERT INTO customers (customer_name, customer_email, customer_phone, country, customer_type, loyalty_points, credit_limit, is_verified) VALUES ('Local Shop Inc', 'sales@localshop.com', '+1-555-1003', 'United States', 'RETAIL', 500, 50000.00, FALSE);

INSERT INTO products (category_id, product_name, product_description, sku_code, unit_price, cost_price, quantity_in_stock, reorder_level, weight_kg, dimensions_length_cm, dimensions_width_cm, dimensions_height_cm, manufacturer_name, warranty_months, is_discontinued) VALUES (1, 'High-Performance Laptop Computer', 'Professional laptop with advanced specifications', 'TECH-LAP-001', 1499.99, 900.00, 150, 20, 2.150, 35.50, 24.00, 1.80, 'TechManufacturing Inc', 24, FALSE);
INSERT INTO products (category_id, product_name, product_description, sku_code, unit_price, cost_price, quantity_in_stock, reorder_level, weight_kg, manufacturer_name, warranty_months, is_discontinued) VALUES (1, 'Wireless USB-C Mouse with Precision Tracking', 'Ergonomic wireless mouse for productivity', 'TECH-MOU-002', 49.99, 15.00, 500, 50, 0.150, 'PeripheralTech', 12, FALSE);
INSERT INTO products (category_id, product_name, product_description, sku_code, unit_price, cost_price, quantity_in_stock, reorder_level, manufacturer_name, warranty_months, is_discontinued) VALUES (2, 'Enterprise Software License Annual Subscription', 'Comprehensive business management software', 'SOFT-ENT-001', 5000.00, 1500.00, 45, 5, 'SoftwareSolutions Co', 12, FALSE);

INSERT INTO orders (customer_id, required_delivery_date, order_status, total_order_amount, tax_amount, discount_percentage, shipping_cost, payment_method, payment_status, special_instructions) VALUES (1, CURRENT_DATE + INTERVAL '7 days', 'CONFIRMED', 14999.90, 1200.00, 5.00, 50.00, 'BANK_TRANSFER', 'PAID', 'Please deliver to the main office reception');
INSERT INTO orders (customer_id, required_delivery_date, order_status, total_order_amount, tax_amount, discount_percentage, shipping_cost, payment_method, payment_status, special_instructions) VALUES (2, CURRENT_DATE + INTERVAL '14 days', 'PROCESSING', 7499.95, 600.00, 0.00, 75.00, 'CREDIT_CARD', 'PAID', 'Handle with care - fragile items');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_purchase, discount_applied_percentage, line_item_total) VALUES (1, 1, 10, 1499.99, 5.00, 14249.905);
INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_purchase, discount_applied_percentage, line_item_total) VALUES (2, 2, 150, 49.99, 0.00, 7498.50);

INSERT INTO inventory_transactions (product_id, transaction_type, quantity_changed, transaction_reference_number, reason_for_transaction, performed_by_employee_id, notes) VALUES (1, 'IN', 100, 'RECV-2024-001', 'Stock replenishment from supplier', 1, 'Received from TechManufacturing Inc');
INSERT INTO inventory_transactions (product_id, transaction_type, quantity_changed, transaction_reference_number, reason_for_transaction, performed_by_employee_id, notes) VALUES (3, 'OUT', -10, 'ORD-2024-001', 'Shipped with order ORD-2024-001', 1, 'Order fulfillment');

INSERT INTO audit_logs (table_name, record_id, operation_type, changed_by_user, change_timestamp) VALUES ('products', 1, 'INSERT', 'postgres', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, record_id, operation_type, changed_by_user, change_timestamp) VALUES ('orders', 1, 'INSERT', 'postgres', CURRENT_TIMESTAMP);