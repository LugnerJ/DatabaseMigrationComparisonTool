DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_assets;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_assets (
    id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    serial_number VARCHAR(100),
    purchase_price INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON project_logs TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) 
VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) 
VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 85000);

INSERT INTO projects (title, description, start_date, status, manager_id) 
VALUES ('Database Migration', 'Migrate legacy data to Postgres 16', '2023-10-01', 'In Progress', 1);

INSERT INTO project_tasks (project_id, task_name, due_date, priority) 
VALUES (1, 'Schema Design', '2023-11-01', 1);
INSERT INTO project_tasks (project_id, task_name, due_date, priority) 
VALUES (1, 'Data Validation', '2023-12-01', 2);
INSERT INTO project_tasks (project_id, task_name, due_date, priority) 
VALUES (1, 'Performance Tuning', '2024-01-01', 1);

INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Initiated migration process.');
INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Completed schema mapping.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE company_assets ADD COLUMN acquisition_date DATE;

INSERT INTO company_assets (asset_name, serial_number, purchase_price, assigned_to) 
VALUES ('Laptop', 'SN-001', 1500, 1);
INSERT INTO company_assets (asset_name, serial_number, purchase_price, assigned_to) 
VALUES ('Monitor', 'SN-002', 300, 1);

CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_trail (table_name, action_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_trail (table_name, action_type, changed_by) VALUES ('employees', 'INSERT', 'admin');

CREATE TABLE office_supplies (
    id SERIAL PRIMARY KEY,
    item_name VARCHAR(100),
    stock_count INTEGER,
    reorder_level INTEGER
);

INSERT INTO office_supplies (item_name, stock_count, reorder_level) VALUES ('Pens', 500, 50);
INSERT INTO office_supplies (item_name, stock_count, reorder_level) VALUES ('Paper', 100, 20);

CREATE TABLE client_contacts (
    id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(255),
    project_id INTEGER REFERENCES projects(id)
);

INSERT INTO client_contacts (client_name, contact_email, project_id) 
VALUES ('Client X', 'contact@clientx.com', 1);

CREATE TABLE vendor_services (
    id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_start DATE,
    contract_end DATE
);

INSERT INTO vendor_services (vendor_name, contract_start, contract_end) 
VALUES ('AWS', '2023-01-01', '2024-01-01');

CREATE TABLE software_licenses (
    id SERIAL PRIMARY KEY,
    license_key VARCHAR(255),
    software_name VARCHAR(255),
    expiry_date DATE
);

INSERT INTO software_licenses (license_key, software_name, expiry_date) 
VALUES ('KEY-12345', 'JetBrains', '2024-12-31');

CREATE TABLE meeting_rooms (
    id SERIAL PRIMARY KEY,
    room_name VARCHAR(50),
    capacity INTEGER
);

INSERT INTO meeting_rooms (room_name, capacity) VALUES ('Alpha', 10);
INSERT INTO meeting_rooms (room_name, capacity) VALUES ('Beta', 5);

CREATE TABLE conference_bookings (
    id SERIAL PRIMARY KEY,
    room_id INTEGER REFERENCES meeting_rooms(id),
    booked_by INTEGER REFERENCES employees(id),
    booking_time TIMESTAMP
);

INSERT INTO conference_bookings (room_id, booked_by, booking_time) 
VALUES (1, 1, '2023-11-05 10:00:00');