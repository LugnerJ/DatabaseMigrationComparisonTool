DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) CHECK (budget >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) CHECK (unit_price >= 0),
    category VARCHAR(50) NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE NOT NULL,
    quantity_in_stock INT CHECK (quantity_in_stock >= 0) NOT NULL,
    reorder_level INT CHECK (reorder_level >= 0) NOT NULL,
    warehouse_location VARCHAR(50) NOT NULL,
    last_restocked TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) CHECK (total_amount >= 0) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    sales_rep_id INT REFERENCES employees(employee_id),
    payment_details JSON DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) NOT NULL,
    product_id INT REFERENCES products(product_id) NOT NULL,
    quantity INT CHECK (quantity > 0) NOT NULL,
    unit_price NUMERIC(10, 2) CHECK (unit_price >= 0) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount >= 0 AND discount <= 100),
    total_line_amount NUMERIC(12, 2) CHECK (total_line_amount >= 0) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT '{}',
    new_values JSON DEFAULT '{}'
);

INSERT INTO departments (department_name, location, budget) VALUES 
('Executive', 'New York', 5000000.00),
('Engineering', 'San Francisco', 8000000.00),
('Sales', 'Chicago', 3000000.00),
('Human Resources', 'New York', 1000000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, manager_id, is_active, metadata) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', '2018-03-15', 'CEO', 250000.00, 1, NULL, TRUE, '{"level": "executive", "office": "NY-1"}'),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '555-0102', '2019-06-01', 'CTO', 180000.00, 2, 1, TRUE, '{"level": "executive", "office": "SF-1"}'),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', '2020-01-15', 'Lead Developer', 130000.00, 2, 2, TRUE, '{"level": "senior", "office": "SF-2"}'),
('Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', '2021-09-10', 'Sales Manager', 110000.00, 3, 1, TRUE, '{"level": "manager", "office": "CH-1"}'),
('Evan', 'Wright', 'evan.wright@enterprise.com', '555-0105', '2022-02-20', 'HR Specialist', 75000.00, 4, 1, TRUE, '{"level": "staff", "office": "NY-2"}');

INSERT INTO products (product_code, product_name, description, unit_price, category, is_discontinued, attributes) VALUES 
('PROD-001', 'Enterprise Server X1', 'High-performance rackmount server with 64GB RAM', 2499.99, 'Hardware', FALSE, '{"weight_kg": 14.5, "warranty_years": 3}'),
('PROD-002', 'Cloud Storage Appliance 10TB', 'Network attached storage for enterprise data lakes', 1299.50, 'Hardware', FALSE, '{"weight_kg": 8.2, "warranty_years": 2}'),
('PROD-003', 'Developer IDE License', 'Annual subscription for advanced software development suite', 299.00, 'Software', FALSE, '{"license_type": "per_user", "cloud_sync": true}'),
('PROD-004', 'Security Firewall Pro', 'Next-generation firewall appliance with deep packet inspection', 899.00, 'Hardware', FALSE, '{"weight_kg": 4.1, "throughput_gbps": 10}'),
('PROD-005', 'Database Monitoring Tool', 'Real-time database performance tuning and anomaly detection', 550.00, 'Software', FALSE, '{"license_type": "per_server", "cloud_sync": true}');

INSERT INTO inventory (product_id, quantity_in_stock, reorder_level, warehouse_location, last_restocked) VALUES 
(1, 45, 10, 'WH-NY-01', CURRENT_TIMESTAMP),
(2, 20, 5, 'WH-SF-01', CURRENT_TIMESTAMP),
(3, 150, 25, 'WH-CH-01', CURRENT_TIMESTAMP),
(4, 30, 8, 'WH-NY-02', CURRENT_TIMESTAMP),
(5, 75, 15, 'WH-SF-02', CURRENT_TIMESTAMP);

INSERT INTO orders (customer_name, customer_email, total_amount, order_status, shipping_address, sales_rep_id, payment_details) VALUES 
('Acme Corporation', 'purchasing@acme.com', 7799.47, 'COMPLETED', '123 Industrial Parkway, Metropolis, NY 10001', 4, '{"method": "CREDIT_CARD", "card_last4": "4242"}'),
('Globex Corporation', 'orders@globex.com', 2599.00, 'PROCESSING', '456 Nuclear Plant Road, Sector 7, Springfield, OR 97477', 4, '{"method": "WIRE_TRANSFER", "reference": "TRX-98765"}'),
('Initech LLC', 'billing@initech.com', 1149.00, 'PENDING', '789 Business Rd, Suite 400, Austin, TX 78701', 4, '{"method": "CREDIT_CARD", "card_last4": "8888"}');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, total_line_amount) VALUES 
(1, 1, 2, 2499.99, 0.00, 4999.98),
(1, 3, 2, 299.00, 10.00, 538.20),
(1, 4, 2, 899.00, 5.00, 1708.10),
(2, 2, 2, 1299.50, 0.00, 2599.00),
(3, 4, 1, 899.00, 0.00, 899.00),
(3, 5, 1, 550.00, 20.00, 440.00);

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values) VALUES 
('products', 1, 'INSERT', '{}', '{"product_name": "Enterprise Server X1"}'),
('orders', 1, 'INSERT', '{}', '{"customer_name": "Acme Corporation", "total_amount": 7799.47}');

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

REVOKE CREATE ON SCHEMA public FROM PUBLIC