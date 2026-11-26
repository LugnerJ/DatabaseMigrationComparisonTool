DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(50),
    emergency_contact VARCHAR(255),
    employment_type VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    internal_notes TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    priority VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    feedback_notes TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    start_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    comments TEXT
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO projects (manager_id, title, status, budget_allocated) VALUES (2, 'Infrastructure Upgrade', 'In Progress', 250000.00);
INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Database Migration', 'High');
INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Server Patching', 'Medium');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'System Architect');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set_used TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN access_token TEXT;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE employees SET middle_name = 'Middle' WHERE first_name = 'John';
UPDATE projects SET region_code = 'US-EAST' WHERE title = 'Infrastructure Upgrade';
UPDATE tasks SET severity_score = 5 WHERE task_name = 'Database Migration';
UPDATE project_assignments SET skill_set_used = 'SQL, PostgreSQL' WHERE role_description = 'Lead Developer';
UPDATE departments SET security_level = 2 WHERE name = 'Engineering';
UPDATE employees SET access_token = 'ABC-123-XYZ' WHERE email = 'john.doe@corp.com';
UPDATE projects SET risk_factor = 0.15 WHERE title = 'Infrastructure Upgrade';
UPDATE tasks SET dependency_id = 2 WHERE task_name = 'Database Migration';
UPDATE project_assignments SET manager_approval = TRUE WHERE role_description = 'Lead Developer';
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 2000000.00, 'Building C', 'MKT-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, middle_name) VALUES (2, 'Alice', 'Johnson', 'alice.j@corp.com', 75000.00, 'Marie');
INSERT INTO projects (manager_id, title, status, budget_allocated, region_code) VALUES (2, 'Brand Campaign', 'Planning', 50000.00, 'US-WEST');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, severity_score) VALUES (1, 1, 'Unit Testing', 'Low', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description, skill_set_used) VALUES (1, 2, 'Project Manager', 'Agile');
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN time_spent_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN hourly_billing_rate NUMERIC(10, 2);
UPDATE departments SET last_audit_date = '2023-10-01' WHERE internal_code = 'ENG-01';
UPDATE employees SET preferred_language = 'English' WHERE email = 'john.doe@corp.com';
UPDATE projects SET estimated_roi = 12.50 WHERE title = 'Infrastructure Upgrade';
UPDATE tasks SET time_spent_hours = 40.50 WHERE task_name = 'Database Migration';
UPDATE project_assignments SET hourly_billing_rate = 150.00 WHERE role_description = 'Lead Developer';
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN final_report_link TEXT;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
UPDATE departments SET department_head_id = 2 WHERE name = 'Engineering';
UPDATE employees SET blood_type = 'O+' WHERE email = 'john.doe@corp.com';
UPDATE projects SET final_report_link = 'https://docs.corp.com/rep1' WHERE title = 'Infrastructure Upgrade';
UPDATE tasks SET peer_review_required = TRUE WHERE task_name = 'Database Migration';
UPDATE project_assignments SET offboarding_date = '2025-12-31' WHERE role_description = 'Lead Developer';
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 3000000.00, 'Building D', 'SLS-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, middle_name, preferred_language) VALUES (3, 'Bob', 'Brown', 'bob.b@corp.com', 65000.00, 'Alan', 'French');
INSERT INTO projects (manager_id, title, status, budget_allocated, region_code, estimated_roi) VALUES (3, 'Global Expansion', 'Active', 1000000.00, 'INTL', 25.00);
INSERT INTO tasks (project_id, assigned_to, task_name, priority, severity_score, time_spent_hours) VALUES (2, 3, 'Market Analysis', 'High', 8, 120.00);
INSERT INTO project_assignments (project_id, employee_id, role_description, skill_set_used, hourly_billing_rate) VALUES (2, 3, 'Analyst', 'Strategic Planning', 200.00);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
UPDATE departments SET room_number = 'A101' WHERE internal_code = 'ENG-01';
UPDATE employees SET emergency_contact_phone = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE projects SET stakeholder_email = 'ceo@corp.com' WHERE title = 'Infrastructure Upgrade';
UPDATE tasks SET hardware_required = TRUE WHERE task_name = 'Database Migration';
UPDATE project_assignments SET security_clearance_level = 3 WHERE role_description = 'Lead Developer';
COMMIT;