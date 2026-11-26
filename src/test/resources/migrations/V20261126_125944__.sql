DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS server_inventory;
DROP TABLE IF EXISTS software_assets;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS building_maintenance;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE office_locations (
    loc_id INTEGER PRIMARY KEY,
    address TEXT,
    capacity INTEGER,
    floor_level INTEGER
);

CREATE TABLE building_maintenance (
    maintenance_id SERIAL PRIMARY KEY,
    loc_id INTEGER REFERENCES office_locations(loc_id),
    description TEXT,
    scheduled_date DATE
);

CREATE TABLE software_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    license_key VARCHAR(255),
    expiry_date DATE
);

CREATE TABLE server_inventory (
    server_id SERIAL PRIMARY KEY,
    hostname VARCHAR(100),
    ip_address VARCHAR(15),
    rack_number INTEGER
);

CREATE TABLE vendor_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_value NUMERIC(15, 2),
    signing_date DATE
);

CREATE TABLE resource_allocation (
    allocation_id SERIAL PRIMARY KEY,
    resource_type VARCHAR(100),
    quantity INTEGER,
    project_id INTEGER REFERENCES projects(project_id)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Marketing', 200000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (3, 'HR', 100000.00);

INSERT INTO users (username, email, dept_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO users (username, email, dept_id) VALUES ('charlie_hr', 'charlie@company.com', 3);

INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Database Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Q1 Branding', '2023-02-01', 2);

INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Schema Design', 'Done', 1);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Query Optimization', 'In Progress', 2);

INSERT INTO office_locations (loc_id, address, capacity, floor_level) VALUES (101, '123 Tech Lane', 50, 1);
INSERT INTO office_locations (loc_id, address, capacity, floor_level) VALUES (102, '456 Market St', 30, 2);

INSERT INTO software_assets (asset_name, license_key, expiry_date) VALUES ('Editor Pro', 'XYZ-123', '2025-12-31');

INSERT INTO server_inventory (hostname, ip_address, rack_number) VALUES ('db-prod-01', '192.168.1.10', 5);

INSERT INTO vendor_contracts (vendor_name, contract_value, signing_date) VALUES ('CloudProvider Inc', 75000.00, '2023-01-15');

INSERT INTO resource_allocation (resource_type, quantity, project_id) VALUES ('Workstation', 5, 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE software_assets ADD COLUMN version VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN region VARCHAR(50);
ALTER TABLE server_inventory ADD COLUMN os_version VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE vendor_contracts ADD COLUMN renewal_date DATE;
ALTER TABLE building_maintenance ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN changed_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE resource_allocation ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;