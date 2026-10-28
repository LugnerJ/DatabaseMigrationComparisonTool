DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS auditor_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_details CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2),
    job_title VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    customer_tier VARCHAR(20) DEFAULT 'STANDARD',
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    sales_rep_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_fee NUMERIC(10, 2) DEFAULT 0.00,
    taxes NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(15, 2) NOT NULL,
    payment_method VARCHAR(50),
    internal_notes TEXT
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_details (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    item_id INTEGER REFERENCES inventory_items(item_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(15, 2) NOT NULL
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

INSERT INTO departments (department_code, department_name, budget) VALUES 
('HR', 'Human Resources', 500000.00),
('ENG', 'Engineering', 2500000.00),
('SALES', 'Global Sales', 1500000.00),
('MKT', 'Marketing', 800000.00),
('FIN', 'Finance', 1200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', '2015-03-15', 85000.00, 'HR Director'),
(2, 'Bob', 'Jones', 'bob.jones@enterprise.com', '555-0102', '2016-06-01', 145000.00, 'Principal Architect'),
(3, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', '2018-09-12', 95000.00, 'Sales Manager'),
(4, 'Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', '2019-01-20', 110000.00, 'Marketing Lead'),
(5, 'Ethan', 'Hunt', 'ethan.hunt@enterprise.com', '555-0105', '2020-11-05', 130000.00, 'Financial Controller');

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, credit_limit, customer_tier, address_line1, city, postal_code, country, is_preferred) VALUES 
('Acme Corp', 'Road', 'Runner', 'road.runner@acme.com', 25000.00, 'PLATINUM', '123 Desert Way', 'Phoenix', '85001', 'USA', TRUE),
('Globex Corporation', 'Hank', 'Scorpio', 'hank@globex.com', 50000.00, 'DIAMOND', '789 Volcanic Lair', 'Cypress Creek', '97477', 'USA', TRUE),
('Stark Industries', 'Pepper', 'Potts', 'pepper@stark.com', 100000.00, 'DIAMOND', '10880 Malibu Point', 'Malibu', '90265', 'USA', TRUE),
('Wayne Enterprises', 'Lucius', 'Fox', 'lucius@wayne.com', 75000.00, 'PLATINUM', '1007 Mountain Drive', 'Gotham', '40001', 'USA', TRUE),
('Initech', 'Bill', 'Lumbergh', 'bill@initech.com', 10000.00, 'STANDARD', '4120 Freemont Ave', 'Austin', '78751', 'USA', FALSE);

INSERT INTO inventory_items (sku, product_name, description, unit_price, stock_quantity, weight_kg) VALUES 
('SKU-001-A', 'Enterprise Server Blade X100', 'High performance rack-mountable server blade with dual processors.', 2499.99, 45, 12.500),
('SKU-002-B', 'Enterprise Storage Array 10TB', 'High capacity NVMe storage array for enterprise data centers.', 4999.50, 15, 8.200),
('SKU-003-C', 'Managed Switch 48-Port Gigabit', 'Layer 3 managed switch with PoE+ support for office networks.', 799.00, 120, 4.100),
('SKU-004-D', 'Secure Firewall Appliance Pro', 'Next-generation threat defense firewall with deep packet inspection.', 1850.00, 30, 5.600),
('SKU-005-E', 'Workstation Pro Ultra', 'High-end developer workstation with 64GB RAM and dedicated GPU.', 3200.00, 60, 14.000);

INSERT INTO orders (customer_id, sales_rep_id, status, shipping_fee, taxes, discount_amount, total_amount, payment_method) VALUES 
(1, 3, 'COMPLETED', 150.00, 200.00, 100.00, 2749.99, 'CREDIT_CARD'),
(2, 3, 'PROCESSING', 300.00, 400.00, 250.00, 5449.50, 'WIRE_TRANSFER'),
(3, 3, 'SHIPPED', 50.00, 60.00, 0.00, 909.00, 'CREDIT_CARD'),
(4, 3, 'PENDING', 120.00, 150.00, 50.00, 2070.00, 'CREDIT_CARD'),
(5, 3, 'COMPLETED', 200.00, 250.00, 300.00, 3350.00, 'WIRE_TRANSFER');

INSERT INTO order_details (order_id, item_id, quantity, unit_price, discount_applied, line_total) VALUES 
(1, 1, 1, 2499.99, 0.00, 2499.99),
(2, 2, 1, 4999.50, 0.00, 4999.50),
(3, 3, 1, 799.00, 0.00, 799.00),
(4, 4, 1, 1850.00, 0.00, 1850.00),
(5, 5, 1, 3200.00, 0.00, 3200.00);

INSERT INTO audit_log (table_name, action_type, record_id, payload) VALUES 
('departments', 'INSERT', 1, 'Initial seed of Human Resources department'),
('employees', 'INSERT', 1, 'Initial seed of Alice Smith'),
('customers', 'INSERT', 1, 'Initial seed of Acme Corp'),
('inventory_items', 'INSERT', 1, 'Initial seed of Enterprise Server Blade X100'),
('orders', 'INSERT', 1, 'Initial seed of Order 1');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public FROM auditor_user;

ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE inventory_items OWNER TO migration_admin;
ALTER TABLE order_details OWNER TO migration_admin;
ALTER TABLE audit_log OWNER TO migration_admin