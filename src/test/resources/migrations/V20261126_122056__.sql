DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_user;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50),
    headquarters_city VARCHAR(100),
    annual_revenue NUMERIC(20, 2),
    contact_email VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    budget INTEGER,
    floor_number INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget_allocated INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    join_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_score INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action_performed VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp_executed TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    additional_info TEXT
);
ALTER TABLE organizations ADD COLUMN legacy_system_id VARCHAR(20);
ALTER TABLE organizations ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_admin;
INSERT INTO organizations (org_id, org_name, tax_id, annual_revenue) VALUES (1, 'Global Corp', 'TAX-001', 1000000);
INSERT INTO employees (emp_id, org_id, first_name, last_name, email) VALUES (101, 1, 'John', 'Doe', 'john.doe@global.com');
INSERT INTO departments (dept_id, org_id, dept_name, manager_id) VALUES (10, 1, 'Engineering', 101);
INSERT INTO projects (project_id, dept_id, project_name, status) VALUES (500, 10, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (1001, 500, 'Database setup', FALSE);
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('PROJECT', 500, 'CREATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('TASK', 1001, 'CREATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('ORG', 1, 'UPDATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('EMP', 101, 'CREATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('DEPT', 10, 'CREATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('PROJECT', 500, 'UPDATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('TASK', 1001, 'UPDATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('ORG', 1, 'DELETE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('EMP', 101, 'UPDATE');
INSERT INTO audit_logs (entity_type, entity_id, action_performed) VALUES ('DEPT', 10, 'UPDATE');