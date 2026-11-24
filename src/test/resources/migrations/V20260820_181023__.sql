DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(20) UNIQUE NOT NULL,
    budget NUMERIC(12, 2) CHECK (budget >= 0),
    established_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    salary NUMERIC(10, 2) CHECK (salary > 0),
    performance_score INT CHECK (performance_score BETWEEN 1 AND 10),
    metadata TEXT
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    customer_name VARCHAR(150) NOT NULL,
    customer_email VARCHAR(150) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount_percentage >= 0 AND discount_percentage <= 100)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);
INSERT INTO departments (name, code, budget, is_active) 
VALUES ('Executive Management', 'EXEC', 500000.00, TRUE);
INSERT INTO departments (name, code, budget, is_active) 
VALUES ('Research and Development', 'RND', 1200000.00, TRUE);
INSERT INTO departments (name, code, budget, is_active) 
VALUES ('Sales and Marketing', 'SALES', 800000.00, TRUE);
INSERT INTO departments (name, code, budget, is_active) 
VALUES ('Human Resources', 'HR', 300000.00, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score, metadata)
VALUES (1, 'Alice', 'Smith', 'alice.smith@enterprise.com', 120000.00, 9, '{"title": "CEO", "level": "Executive"}');
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score, metadata)
VALUES (2, 'Bob', 'Johnson', 'bob.johnson@enterprise.com', 95000.00, 8, '{"title": "Lead Engineer", "level": "Senior"}');
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score, metadata)
VALUES (3, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', 85000.00, 7, '{"title": "Account Manager", "level": "Mid"}');
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score, metadata)
VALUES (4, 'Diana', 'Prince', 'diana.prince@enterprise.com', 75000.00, 8, '{"title": "HR Specialist", "level": "Mid"}');
INSERT INTO categories (parent_category_id, name, description)
VALUES (NULL, 'Electronics', 'Electronic devices and accessories');
INSERT INTO categories (parent_category_id, name, description)
VALUES (1, 'Computers', 'Laptops, desktops, and components');
INSERT INTO categories (parent_category_id, name, description)
VALUES (1, 'Mobile Phones', 'Smartphones and smartwatches');
INSERT INTO categories (parent_category_id, name, description)
VALUES (NULL, 'Office Supplies', 'Paper, pens, and desk equipment');
INSERT INTO products (category_id, sku, name, unit_price, stock_quantity, details)
VALUES (2, 'ELEC-COMP-001', 'High-Performance Laptop', 1200.50, 45, '16GB RAM, 512GB SSD');
INSERT INTO products (category_id, sku, name, unit_price, stock_quantity, details)
VALUES (2, 'ELEC-COMP-002', 'Mechanical Keyboard', 89.99, 150, 'RGB Backlit, Blue Switches');
INSERT INTO products (category_id, sku, name, unit_price, stock_quantity, details)
VALUES (3, 'ELEC-MOB-001', 'Flagship Smartphone', 999.00, 30, 'OLED Display, 128GB');
INSERT INTO products (category_id, sku, name, unit_price, stock_quantity, details)
VALUES (4, 'OFF-SUP-001', 'Ergonomic Office Chair', 250.00, 20, 'Adjustable height and lumbar support');
INSERT INTO orders (employee_id, customer_name, customer_email, status, total_amount)
VALUES (3, 'Acme Corp', 'purchasing@acmecorp.com', 'COMPLETED', 1379.49);
INSERT INTO orders (employee_id, customer_name, customer_email, status, total_amount)
VALUES (3, 'Globex Corporation', 'orders@globex.com', 'PROCESSING', 999.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
VALUES (1, 1, 1, 1200.50, 0.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
VALUES (1, 2, 2, 89.99, 5.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
VALUES (2, 3, 1, 999.00, 0.00);
INSERT INTO audit_logs (table_name, operation, record_id, payload)
VALUES ('departments', 'INSERT', 1, 'Initial seed for Executive Management');
INSERT INTO audit_logs (table_name, operation, record_id, payload)
VALUES ('employees', 'INSERT', 1, 'Initial seed for employee Alice Smith');
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON categories TO data_analyst;
GRANT SELECT ON products TO data_analyst;
GRANT SELECT ON orders TO data_analyst;
GRANT SELECT ON order_items TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON products TO app_user;
GRANT SELECT ON categories TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin