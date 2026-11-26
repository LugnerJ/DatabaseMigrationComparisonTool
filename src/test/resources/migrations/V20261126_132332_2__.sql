DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS warehouse_locations;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS data_reader_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50),
    metadata_info TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    priority_level INTEGER
);
CREATE TABLE warehouse_locations (
    location_id SERIAL PRIMARY KEY,
    aisle_number INTEGER,
    shelf_number INTEGER,
    bin_number INTEGER,
    storage_type VARCHAR(50),
    capacity_limit INTEGER
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE,
    item_name VARCHAR(255),
    unit_cost NUMERIC(10, 2),
    quantity_on_hand INTEGER,
    location_id INTEGER REFERENCES warehouse_locations(location_id),
    last_restock_date DATE,
    supplier_name VARCHAR(255)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    user_performed VARCHAR(100),
    timestamp_executed TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse_locations TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO db_admin_user;
GRANT SELECT ON departments TO data_reader_user;
GRANT SELECT ON employees TO data_reader_user;
GRANT SELECT ON project_assignments TO data_reader_user;
GRANT SELECT ON warehouse_locations TO data_reader_user;
GRANT SELECT ON inventory_items TO data_reader_user;
INSERT INTO departments (name, location_code, budget) VALUES ('Engineering', 'B-101', 500000.00);
INSERT INTO departments (name, location_code, budget) VALUES ('Sales', 'A-202', 250000.00);
INSERT INTO departments (name, location_code, budget) VALUES ('Marketing', 'C-303', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@example.com', 2, 70000.00);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (1, 'System Upgrade', 120);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (2, 'API Integration', 80);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (3, 'Campaign Alpha', 40);
INSERT INTO warehouse_locations (aisle_number, shelf_number, bin_number, capacity_limit) VALUES (1, 1, 1, 1000);
INSERT INTO warehouse_locations (aisle_number, shelf_number, bin_number, capacity_limit) VALUES (1, 1, 2, 1000);
INSERT INTO inventory_items (sku, item_name, unit_cost, quantity_on_hand, location_id) VALUES ('HW-001', 'Server Rack', 1200.00, 5, 1);
INSERT INTO inventory_items (sku, item_name, unit_cost, quantity_on_hand, location_id) VALUES ('HW-002', 'Network Switch', 450.00, 20, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE inventory_items ADD COLUMN manufacturer_part_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE inventory_items ALTER COLUMN item_name SET DATA TYPE VARCHAR(300);
ALTER TABLE audit_logs ALTER COLUMN action_type SET DATA TYPE VARCHAR(100);
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INIT', 'All', 'Initial migration completed');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('ADMIN', 'Users', 'Admin user created');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('READ', 'Users', 'Reader user created');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('LOAD', 'Inventory', 'Sample data populated');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('STRUCTURE', 'Table_Update', 'Added supplemental columns');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('VERSION', 'System', 'Migration script version 1.0.1 applied');