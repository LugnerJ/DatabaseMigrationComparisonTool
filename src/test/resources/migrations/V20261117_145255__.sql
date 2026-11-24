DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS supply_chains;
DROP TABLE IF EXISTS supplier_contacts;
DROP TABLE IF EXISTS company_branches;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_structures;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS audit_user;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_structures (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_of_dept VARCHAR(100),
    established_date DATE,
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(200)
);

CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES department_structures(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER
);

CREATE TABLE company_branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(150),
    city VARCHAR(100),
    country VARCHAR(100),
    manager_id INTEGER REFERENCES employee_records(emp_id),
    operating_hours VARCHAR(50)
);

CREATE TABLE supplier_contacts (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200),
    contact_person VARCHAR(150),
    phone_number VARCHAR(30),
    email VARCHAR(255),
    verified_status BOOLEAN DEFAULT FALSE
);

CREATE TABLE supply_chains (
    chain_id SERIAL PRIMARY KEY,
    chain_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    supplier_id INTEGER REFERENCES supplier_contacts(supplier_id),
    priority_level INTEGER
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku_code VARCHAR(50) UNIQUE,
    item_name VARCHAR(255),
    stock_quantity INTEGER,
    reorder_level INTEGER,
    storage_bin VARCHAR(20),
    chain_id INTEGER REFERENCES supply_chains(chain_id),
    last_updated TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    user_performed VARCHAR(100),
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details_summary TEXT
);

CREATE TABLE users_auth (
    user_auth_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(512),
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    deadline DATE,
    status_code VARCHAR(20),
    priority_rank INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    due_date DATE,
    assigned_to INTEGER REFERENCES employee_records(emp_id),
    status VARCHAR(50)
);

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN category_group VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE department_structures ADD COLUMN parent_dept_id INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON audit_logs TO audit_user;
REVOKE ALL ON inventory_items FROM audit_user;

CREATE INDEX idx_emp_name ON employee_records(full_name);
CREATE INDEX idx_item_sku ON inventory_items(sku_code);
CREATE INDEX idx_project_deadline ON projects(deadline);
CREATE INDEX idx_log_timestamp ON audit_logs(timestamp_recorded);
CREATE INDEX idx_task_status ON project_tasks(status);

INSERT INTO department_structures (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG01');
INSERT INTO department_structures (dept_id, dept_name, dept_code) VALUES (2, 'Logistics', 'LOG02');
INSERT INTO department_structures (dept_id, dept_name, dept_code) VALUES (3, 'Human Resources', 'HR03');

INSERT INTO employee_records (full_name, email_address, dept_id) VALUES ('Alice Smith', 'alice@company.com', 1);
INSERT INTO employee_records (full_name, email_address, dept_id) VALUES ('Bob Jones', 'bob@company.com', 2);

INSERT INTO projects (title, status_code, priority_rank) VALUES ('System Migration', 'ACTIVE', 1);
INSERT INTO projects (title, status_code, priority_rank) VALUES ('Warehouse Expansion', 'PENDING', 2);

INSERT INTO inventory_items (sku_code, item_name, stock_quantity) VALUES ('SKU-001', 'Server Rack', 15);
INSERT INTO inventory_items (sku_code, item_name, stock_quantity) VALUES ('SKU-002', 'Network Cable', 500);

INSERT INTO audit_logs (action_type, table_affected, user_performed) VALUES ('CREATE', 'projects', 'admin');
INSERT INTO audit_logs (action_type, table_affected, user_performed) VALUES ('UPDATE', 'inventory_items', 'application_manager');

INSERT INTO users_auth (username, password_hash) VALUES ('admin', 'hash_placeholder');
INSERT INTO users_auth (username, password_hash) VALUES ('app_user', 'hash_placeholder');

UPDATE employee_records SET salary_grade = 5 WHERE dept_id = 1;
UPDATE projects SET estimated_cost = 50000.00 WHERE project_id = 1;
UPDATE inventory_items SET last_updated = CURRENT_TIMESTAMP WHERE stock_quantity < 20;

COMMIT;