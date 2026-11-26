DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255),
    description TEXT,
    price NUMERIC(12, 2),
    stock_quantity INTEGER,
    category VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50),
    shipping_address VARCHAR(255),
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(12, 2),
    discount NUMERIC(5, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    user_name VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Marketing', 'Building B', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, 'Software Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 80000.00, 'Sales Rep');
INSERT INTO products (product_id, product_name, description, price, stock_quantity, category) VALUES (101, 'Laptop', 'Pro model', 1200.00, 50, 'Electronics');
INSERT INTO products (product_id, product_name, description, price, stock_quantity, category) VALUES (102, 'Mouse', 'Wireless', 25.00, 200, 'Electronics');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (501, 'John', 'Doe', 'john@gmail.com');
INSERT INTO orders (order_id, customer_id, total_amount, status) VALUES (1001, 501, 1225.00, 'Processing');
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (5001, 1001, 101, 1, 1200.00);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (5002, 1001, 102, 1, 25.00);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE customers ADD COLUMN gender VARCHAR(10);
ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN delivery_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN client_port INTEGER;
ALTER TABLE audit_logs ADD COLUMN server_port INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN is_success BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN metadata TEXT;
ALTER TABLE audit_logs ADD COLUMN raw_query TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms NUMERIC(10, 3);
ALTER TABLE audit_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN version VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN branch VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN correlation_id UUID;
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN platform VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN device_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN browser VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN os VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN language VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN geo_location VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN timezone VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN carrier VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN connection_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN battery_level NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN is_charging BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN screen_resolution VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN orientation VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN build_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN schema_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN migration_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN deployment_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN region VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN availability_zone VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN instance_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN host_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN container_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN image_tag VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN cluster_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN pod_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN namespace VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN service_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN span_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN parent_span_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN sampling_rate NUMERIC(5, 4);
ALTER TABLE audit_logs ADD COLUMN flags VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN tags TEXT;
ALTER TABLE audit_logs ADD COLUMN attributes TEXT;
ALTER TABLE audit_logs ADD COLUMN resource_attributes TEXT;
ALTER TABLE audit_logs ADD COLUMN scope_attributes TEXT;
ALTER TABLE audit_logs ADD COLUMN span_kind VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN status_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN status_message TEXT;
ALTER TABLE audit_logs ADD COLUMN event_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN event_attributes TEXT;
ALTER TABLE audit_logs ADD COLUMN log_record_id UUID;
ALTER TABLE audit_logs ADD COLUMN trace_flags VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_state VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN severity_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_text VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN body TEXT;
ALTER TABLE audit_logs ADD COLUMN resource_schema_url TEXT;
ALTER TABLE audit_logs ADD COLUMN scope_name VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN scope_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN scope_schema_url TEXT;
ALTER TABLE audit_logs ADD COLUMN log_level VARCHAR(20)