DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS clients;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_auditor;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE NOT NULL,
    billing_address TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) DEFAULT 10000.00,
    contact_email VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100) DEFAULT 'Headquarters',
    annual_budget NUMERIC(15, 2) DEFAULT 500000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(10, 2) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(6, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_code VARCHAR(50) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    sales_rep_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    tracking_number VARCHAR(100),
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INTEGER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    additional_details TEXT
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON clients, orders, order_items TO app_user;
GRANT SELECT ON products, inventory, departments, employees TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON audit_logs TO app_auditor;
GRANT SELECT ON clients, orders, order_items, products, inventory, departments, employees TO app_auditor;

INSERT INTO departments (department_code, department_name, location_city, annual_budget) 
VALUES ('DIR', 'Executive Direction', 'New York', 2500000.00);

INSERT INTO departments (department_code, department_name, location_city, annual_budget) 
VALUES ('SAL', 'Global Sales', 'Chicago', 1200000.00);

INSERT INTO departments (department_code, department_name, location_city, annual_budget) 
VALUES ('IT', 'Information Technology', 'San Francisco', 3500000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager) 
VALUES (1, 'Eleanor', 'Vance', 'eleanor.vance@enterprise.com', '2015-06-01', 145000.00, 'Chief Executive Officer', TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager) 
VALUES (2, 'Marcus', 'Brody', 'marcus.brody@enterprise.com', '2018-03-15', 95000.00, 'Sales Director', TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager) 
VALUES (3, 'Turing', 'Alan', 'alan.turing@enterprise.com', '2019-11-20', 120000.00, 'Principal Architect', TRUE);

INSERT INTO clients (company_name, tax_identifier, billing_address, credit_limit, contact_email) 
VALUES ('Apex Innovations', 'TAX-99281-A', '100 Corporate Blvd, Suite 400, Chicago, IL', 50000.00, 'procurement@apexinnovations.com');

INSERT INTO clients (company_name, tax_identifier, billing_address, credit_limit, contact_email) 
VALUES ('BlueSky Logistics', 'TAX-44102-B', '55 Harbor View Drive, Seattle, WA', 25000.00, 'logistics@blueskylogistics.com');

INSERT INTO products (sku, product_name, description, unit_price, weight_kg) 
VALUES ('SKU-HW-001', 'Enterprise Server Blade X900', 'High density rackmount server blade with dual processors', 2499.99, 12.500);

INSERT INTO products (sku, product_name, description, unit_price, weight_kg) 
VALUES ('SKU-SW-502', 'Cloud Orchestration Suite Enterprise Edition', 'Annual subscription for multi-cloud management platform', 12000.00, 0.000);

INSERT INTO products (sku, product_name, description, unit_price, weight_kg) 
VALUES ('SKU-NW-104', 'Managed Gigabit Switch 48-Port', 'Enterprise-grade network switch with PoE+ support', 850.50, 4.200);

INSERT INTO inventory (product_id, warehouse_code, stock_quantity, reorder_threshold, last_restock_date) 
VALUES (1, 'WH-EAST-01', 45, 5, CURRENT_TIMESTAMP);

INSERT INTO inventory (product_id, warehouse_code, stock_quantity, reorder_threshold, last_restock_date) 
VALUES (2, 'WH-CLOUD-01', 500, 50, CURRENT_TIMESTAMP);

INSERT INTO inventory (product_id, warehouse_code, stock_quantity, reorder_threshold, last_restock_date) 
VALUES (3, 'WH-WEST-02', 120, 15, CURRENT_TIMESTAMP);

INSERT INTO orders (client_id, sales_rep_id, status, shipping_address, tracking_number, total_amount) 
VALUES (1, 2, 'PROCESSING', '100 Corporate Blvd, Suite 400, Chicago, IL', 'TRK-99882711', 14499.98);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage) 
VALUES (1, 1, 1, 2499.99, 0.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage) 
VALUES (1, 2, 1, 12000.00, 0.00);

INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, additional_details) 
VALUES ('app_admin', 'INITIALIZE', 'database', 1, 'Initial migration completed successfully with baseline records.')