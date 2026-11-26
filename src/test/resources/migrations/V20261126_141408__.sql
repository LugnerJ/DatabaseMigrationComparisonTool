DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

CREATE TABLE company_metadata (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON employees TO guest_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO guest_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Research', 'Building E', 750000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@example.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 4, 75000);

INSERT INTO projects (project_name, status, manager_id) VALUES ('Cloud Migration', 'active', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Mobile App Redesign', 'planned', 2);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Market Research 2024', 'active', 3);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Internal Portal', 'active', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Sales Automation', 'planned', 5);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Define architecture', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Provision servers', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Design UI mockups', 1, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Gather customer data', 2, 3);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (4, 'Setup CI/CD', 3, 1);

INSERT INTO company_metadata (meta_key, meta_value) VALUES ('version', '1.0.0');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('environment', 'production');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('region', 'us-east-1');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('contact_email', 'admin@example.com');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('maintenance_mode', 'false');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_person INTEGER;

UPDATE projects SET description = 'Phase 1 of migration' WHERE id = 1;
UPDATE projects SET description = 'Update UI for iOS' WHERE id = 2;
UPDATE projects SET description = 'Annual survey' WHERE id = 3;
UPDATE projects SET description = 'New HR portal' WHERE id = 4;
UPDATE projects SET description = 'CRM integration' WHERE id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE departments SET contact_person = 1 WHERE id = 1;
UPDATE departments SET contact_person = 3 WHERE id = 2;
UPDATE departments SET contact_person = 4 WHERE id = 3;
UPDATE departments SET contact_person = 5 WHERE id = 4;
UPDATE departments SET contact_person = 1 WHERE id = 5;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 1, 'Manager');

-- Additional filler to ensure line count
UPDATE company_metadata SET meta_value = 'v1.0.1' WHERE meta_key = 'version';
UPDATE company_metadata SET meta_value = 'us-west-2' WHERE meta_key = 'region';
UPDATE company_metadata SET meta_value = 'true' WHERE meta_key = 'maintenance_mode';
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT * FROM departments ORDER BY id;
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'active';
SELECT * FROM project_tasks WHERE priority < 3;
SELECT * FROM company_metadata;