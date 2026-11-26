DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    office_id SERIAL PRIMARY KEY,
    office_code VARCHAR(10) UNIQUE NOT NULL,
    street_address VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    staff_count INTEGER,
    headquarter_id INTEGER REFERENCES office_locations(office_id)
);

CREATE TABLE project_meta (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(20),
    description TEXT
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku_code VARCHAR(50) UNIQUE NOT NULL,
    item_name VARCHAR(150),
    unit_price NUMERIC(12, 2),
    stock_quantity INTEGER,
    last_restock_date DATE,
    warehouse_ref_id INTEGER REFERENCES office_locations(office_id)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_email VARCHAR(255),
    task_description TEXT,
    assigned_date TIMESTAMP,
    deadline TIMESTAMP,
    completion_status BOOLEAN DEFAULT FALSE,
    project_ref INTEGER REFERENCES project_meta(project_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES project_meta(project_id),
    staff_ref INTEGER REFERENCES department_staff(staff_id),
    role_title VARCHAR(100),
    allocation_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp_log TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    raw_data TEXT
);

ALTER TABLE department_staff ADD COLUMN region_code VARCHAR(10);
ALTER TABLE department_staff ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN floor_number INTEGER;
ALTER TABLE department_staff ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_meta ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE project_meta ADD COLUMN budget_allocated NUMERIC(18, 2);
ALTER TABLE project_meta ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_meta ADD COLUMN project_type VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN category_name VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE inventory_items ADD COLUMN shelf_location VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN warranty_months INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE employee_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE employee_tasks ADD COLUMN supervisor_comment TEXT;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON department_staff TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_meta TO admin_user;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;
GRANT SELECT, INSERT ON audit_logs TO admin_user;
GRANT SELECT, INSERT ON audit_logs TO analyst_user;

INSERT INTO office_locations (office_code, city) VALUES ('HQ_01', 'New York');
INSERT INTO department_staff (department_name, manager_name) VALUES ('Engineering', 'Alice Smith');
INSERT INTO project_meta (project_name, status_code) VALUES ('Migration Alpha', 'STARTED');
INSERT INTO inventory_items (sku_code, item_name) VALUES ('HW-001', 'Server Rack');
INSERT INTO employee_tasks (employee_email, task_description) VALUES ('dev@corp.com', 'Initial Database Setup');
INSERT INTO project_assignments (role_title, allocation_percentage) VALUES ('Lead Developer', 100.00);
INSERT INTO audit_logs (event_type, affected_table) VALUES ('INITIAL_MIGRATION', 'SYSTEM_TABLES');

INSERT INTO office_locations (office_code, city) VALUES ('BR_02', 'London');
INSERT INTO department_staff (department_name, manager_name) VALUES ('Operations', 'Bob Jones');
INSERT INTO project_meta (project_name, status_code) VALUES ('System Audit', 'PLANNING');
INSERT INTO inventory_items (sku_code, item_name) VALUES ('SW-002', 'Cloud License');
INSERT INTO employee_tasks (employee_email, task_description) VALUES ('ops@corp.com', 'Update security policies');
INSERT INTO project_assignments (role_title, allocation_percentage) VALUES ('Security Analyst', 50.00);
INSERT INTO audit_logs (event_type, affected_table) VALUES ('SEED_DATA', 'ALL_TABLES');

INSERT INTO office_locations (office_code, city) VALUES ('BR_03', 'Tokyo');
INSERT INTO department_staff (department_name, manager_name) VALUES ('Research', 'Charlie Brown');
INSERT INTO project_meta (project_name, status_code) VALUES ('AI Research', 'DEVELOPMENT');
INSERT INTO inventory_items (sku_code, item_name) VALUES ('HW-003', 'GPU Cluster');
INSERT INTO employee_tasks (employee_email, task_description) VALUES ('res@corp.com', 'Tensor model training');
INSERT INTO project_assignments (role_title, allocation_percentage) VALUES ('Researcher', 80.00);
INSERT INTO audit_logs (event_type, affected_table) VALUES ('INITIAL_DATA_LOAD', 'RESEARCH_TABLES');

INSERT INTO office_locations (office_code, city) VALUES ('BR_04', 'Berlin');
INSERT INTO department_staff (department_name, manager_name) VALUES ('Human Resources', 'Diana Prince');
INSERT INTO project_meta (project_name, status_code) VALUES ('Payroll Automation', 'COMPLETED');
INSERT INTO inventory_items (sku_code, item_name) VALUES ('HW-004', 'Workstation');
INSERT INTO employee_tasks (employee_email, task_description) VALUES ('hr@corp.com', 'Employee record cleanup');
INSERT INTO project_assignments (role_title, allocation_percentage) VALUES ('HR Specialist', 40.00);
INSERT INTO audit_logs (event_type, affected_table) VALUES ('INITIAL_DATA_LOAD', 'HR_TABLES')