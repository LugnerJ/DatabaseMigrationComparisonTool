DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_writer;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(12, 2) NOT NULL CHECK (budget >= 0),
    manager_id INTEGER REFERENCES employees(employee_id),
    location VARCHAR(150),
    description TEXT,
    established_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    country VARCHAR(100),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    street_address VARCHAR(255),
    customer_type VARCHAR(50) CHECK (customer_type IN ('individual', 'corporate', 'government')),
    registration_date DATE NOT NULL,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    reorder_level INTEGER DEFAULT 10 CHECK (reorder_level >= 0),
    supplier_id INTEGER,
    is_available BOOLEAN DEFAULT TRUE,
    warranty_months INTEGER DEFAULT 12 CHECK (warranty_months >= 0),
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    manufacturing_date DATE,
    expiration_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date DATE NOT NULL,
    required_date DATE,
    shipped_date DATE,
    order_status VARCHAR(50) CHECK (order_status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled')),
    shipping_address VARCHAR(255),
    billing_address VARCHAR(255),
    total_amount NUMERIC(12, 2) NOT NULL CHECK (total_amount >= 0),
    discount_percentage NUMERIC(5, 2) DEFAULT 0 CHECK (discount_percentage >= 0 AND discount_percentage <= 100),
    tax_amount NUMERIC(10, 2) DEFAULT 0 CHECK (tax_amount >= 0),
    shipping_cost NUMERIC(10, 2) DEFAULT 0 CHECK (shipping_cost >= 0),
    payment_method VARCHAR(50) CHECK (payment_method IN ('credit_card', 'debit_card', 'bank_transfer', 'cash', 'paypal')),
    payment_status VARCHAR(50) CHECK (payment_status IN ('pending', 'completed', 'failed', 'refunded')),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    discount_amount NUMERIC(10, 2) DEFAULT 0 CHECK (discount_amount >= 0),
    tax_amount NUMERIC(10, 2) DEFAULT 0 CHECK (tax_amount >= 0),
    item_status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON employees, departments, customers, products, orders, order_items TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON employees, departments, customers, products, orders, order_items TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT CONNECT ON DATABASE postgres TO app_admin, app_readonly, app_writer;

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_registration_date ON customers(registration_date);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_product_code ON products(product_code);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_order_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);

ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE customers OWNER TO app_admin;
ALTER TABLE products OWNER TO app_admin;
ALTER TABLE orders OWNER TO app_admin;
ALTER TABLE order_items OWNER TO app_admin;

INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary) VALUES ('John', 'Smith', 'john.smith@company.com', '+1-555-0101', CURRENT_DATE - INTERVAL '5 years', 75000.00);
INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary) VALUES ('Jane', 'Doe', 'jane.doe@company.com', '+1-555-0102', CURRENT_DATE - INTERVAL '3 years', 68000.00);
INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary) VALUES ('Robert', 'Johnson', 'robert.johnson@company.com', '+1-555-0103', CURRENT_DATE - INTERVAL '2 years', 65000.00);

INSERT INTO departments (department_name, budget, manager_id, location, description) VALUES ('Sales', 500000.00, 1, 'New York', 'Responsible for all sales operations and customer relationships');
INSERT INTO departments (department_name, budget, manager_id, location, description) VALUES ('Operations', 300000.00, 2, 'Boston', 'Handles day-to-day operational activities and logistics');
INSERT INTO departments (department_name, budget, manager_id, location, description) VALUES ('Finance', 250000.00, 3, 'New York', 'Manages financial records, budgets, and accounting');

INSERT INTO customers (first_name, last_name, email, phone, country, city, postal_code, street_address, customer_type, registration_date) VALUES ('Michael', 'Brown', 'michael.brown@email.com', '+1-555-1001', 'USA', 'New York', '10001', '123 Main St', 'individual', CURRENT_DATE - INTERVAL '1 year');
INSERT INTO customers (first_name, last_name, email, phone, country, city, postal_code, street_address, customer_type, registration_date) VALUES ('Sarah', 'Davis', 'sarah.davis@email.com', '+1-555-1002', 'USA', 'Los Angeles', '90001', '456 Oak Ave', 'corporate', CURRENT_DATE - INTERVAL '6 months');
INSERT INTO customers (first_name, last_name, email, phone, country, city, postal_code, street_address, customer_type, registration_date) VALUES ('William', 'Miller', 'william.miller@email.com', '+1-555-1003', 'Canada', 'Toronto', 'M5V', '789 Pine Rd', 'individual', CURRENT_DATE - INTERVAL '3 months');

INSERT INTO products (product_name, product_code, description, category, unit_price, stock_quantity, reorder_level, warranty_months) VALUES ('Laptop Pro X1', 'LAPTOP-001', 'High-performance laptop for professionals', 'Electronics', 1299.99, 50, 10, 24);
INSERT INTO products (product_name, product_code, description, category, unit_price, stock_quantity, reorder_level, warranty_months) VALUES ('Wireless Mouse Pro', 'MOUSE-001', 'Ergonomic wireless mouse with precision tracking', 'Accessories', 49.99, 200, 50, 12);
INSERT INTO products (product_name, product_code, description, category, unit_price, stock_quantity, reorder_level, warranty_months) VALUES ('USB-C Cable Bundle', 'CABLE-001', 'Pack of 5 premium USB-C cables', 'Cables', 29.99, 500, 100, 12);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, order_status, total_amount, discount_percentage, tax_amount, shipping_cost, payment_method, payment_status) VALUES (1, 1, CURRENT_DATE - INTERVAL '10 days', CURRENT_DATE + INTERVAL '5 days', 'shipped', 1500.00, 5.00, 120.00, 25.00, 'credit_card', 'completed');
INSERT INTO orders (customer_id, employee_id, order_date, required_date, order_status, total_amount, discount_percentage, tax_amount, shipping_cost, payment_method, payment_status) VALUES (2, 2, CURRENT_DATE - INTERVAL '5 days', CURRENT_DATE + INTERVAL '10 days', 'processing', 350.00, 0.00, 28.00, 10.00, 'bank_transfer', 'completed');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_amount) VALUES (1, 1, 1, 1299.99, 65.00, 100.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_amount) VALUES (1, 2, 2, 49.99, 5.00, 8.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_amount) VALUES (2, 3, 1, 29.99, 0.00, 2.40);