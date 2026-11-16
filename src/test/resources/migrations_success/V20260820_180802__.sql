DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_viewer;
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS shipment_items CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100) NOT NULL,
    performance_score INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    metadata TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2),
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    category VARCHAR(50) NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER,
    reorder_threshold INTEGER,
    last_restock_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    origin_warehouse VARCHAR(50) NOT NULL,
    destination_address TEXT NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    dispatch_date TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery DATE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending' NOT NULL,
    shipping_cost NUMERIC(10, 2),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_shipped INTEGER,
    unit_declared_value NUMERIC(10, 2),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    session_info TEXT
);

INSERT INTO departments (department_code, department_name, budget) VALUES 
('HR', 'Human Resources', 500000.00),
('ENG', 'Engineering', 2500000.00),
('SAL', 'Sales', 1500000.00),
('LOG', 'Logistics', 800000.00);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, performance_score, is_manager) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@company.com', '555-0101', '2020-01-15', 75000.00, 'HR Manager', 4, TRUE),
(2, 'Bob', 'Johnson', 'bob.johnson@company.com', '555-0102', '2018-05-20', 120000.00, 'Lead Architect', 5, TRUE),
(3, 'Charlie', 'Brown', 'charlie.brown@company.com', '555-0103', '2019-11-10', 95000.00, 'Senior Account Exec', 4, FALSE),
(4, 'Diana', 'Prince', 'diana.prince@company.com', '555-0104', '2021-03-01', 85000.00, 'Logistics Coordinator', 3, TRUE);

INSERT INTO products (sku, product_name, description, unit_price, weight_kg, dimensions, category, discontinued) VALUES 
('SKU-10001', 'Industrial Widget A', 'High durability widget for manufacturing plants', 150.00, 2.500, '10x10x5', 'Hardware', FALSE),
('SKU-10002', 'Precision Bolt B', 'Titanium alloy bolt for heavy machinery', 5.50, 0.050, '1x1x5', 'Fasteners', FALSE),
('SKU-10003', 'Control Panel C', 'Digital interface panel with touchscreen', 1250.00, 8.200, '30x20x10', 'Electronics', FALSE),
('SKU-10004', 'Hydraulic Hose D', 'Reinforced rubber hose for fluid transfer', 45.00, 1.100, '100x5x5', 'Hydraulics', TRUE);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, reorder_threshold, last_restock_date) VALUES 
(1, 'Warehouse North', 500, 50, '2023-10-01'),
(2, 'Warehouse North', 15000, 2000, '2023-09-15'),
(3, 'Warehouse South', 45, 10, '2023-11-05'),
(4, 'Warehouse East', 0, 100, '2022-01-10');

INSERT INTO shipments (origin_warehouse, destination_address, carrier_name, tracking_number, dispatch_date, estimated_delivery, status, shipping_cost) VALUES 
('Warehouse North', '123 Industrial Way, Detroit, MI', 'FastFreight Corp', 'TRK-99887766', '2023-12-01 08:00:00', '2023-12-05', 'In Transit', 350.00),
('Warehouse South', '456 Commercial Ave, Chicago, IL', 'Global Express', 'TRK-11223344', '2023-12-02 10:30:00', '2023-12-04', 'Delivered', 120.50);

INSERT INTO shipment_items (shipment_id, product_id, quantity_shipped, unit_declared_value) VALUES 
(1, 1, 20, 150.00),
(1, 2, 500, 5.50),
(2, 3, 2, 1250.00);

INSERT INTO audit_log (table_name, record_id, action_type, performed_by, old_values, new_values, session_info) VALUES 
('employees', 1, 'UPDATE', 'migration_admin', '{"salary": 70000.00}', '{"salary": 75000.00}', 'Initial salary review adjustment batch run.');

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO report_viewer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

REVOKE INSERT, UPDATE, DELETE ON departments FROM report_viewer;
REVOKE INSERT, UPDATE, DELETE ON employees FROM report_viewer;
REVOKE INSERT, UPDATE, DELETE ON products FROM report_viewer;
REVOKE INSERT, UPDATE, DELETE ON inventory FROM report_viewer;
REVOKE INSERT, UPDATE, DELETE ON shipments FROM report_viewer;
REVOKE INSERT, UPDATE, DELETE ON shipment_items FROM report_viewer;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM report_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ALTER COLUMN middle_name SET DATA TYPE VARCHAR(60);

ALTER TABLE products ADD COLUMN supplier_code VARCHAR(30);
ALTER TABLE products ALTER COLUMN supplier_code SET DEFAULT 'SUP-DEFAULT';

ALTER TABLE shipments ADD COLUMN priority_level INTEGER;
ALTER TABLE shipments ALTER COLUMN priority_level SET DEFAULT 1;

ALTER TABLE inventory ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE inventory ALTER COLUMN batch_number SET DEFAULT 'BATCH-0000';

ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ALTER COLUMN ip_address SET DEFAULT '127.0.0.1'