DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    head_employee_id INTEGER,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    hours_estimated NUMERIC(5, 2),
    hours_actual NUMERIC(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    complexity_level INTEGER
);
CREATE ROLE developer_role;
CREATE ROLE manager_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT developer_role TO alice_user;
GRANT manager_role TO bob_user;
GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('HR', 'HRD', 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15');
INSERT INTO projects (name, status, priority) VALUES ('Migration Alpha', 'Active', 1);
INSERT INTO projects (name, status, priority) VALUES ('Cloud Shift', 'Planned', 2);
INSERT INTO project_tasks (project_id, task_name, status, hours_estimated) VALUES (1, 'Schema Design', 'In Progress', 40.00);
INSERT INTO project_tasks (project_id, task_name, status, hours_estimated) VALUES (1, 'Data Validation', 'Pending', 20.00);
INSERT INTO project_tasks (project_id, task_name, status, hours_estimated) VALUES (2, 'Infrastructure Setup', 'Pending', 80.00);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Architect');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE employees SET salary = 85000.00 WHERE id = 1;
UPDATE departments SET budget = 500000.00 WHERE code = 'ENG';
UPDATE project_tasks SET status = 'Completed' WHERE task_name = 'Schema Design';
DELETE FROM project_tasks WHERE status = 'Pending' AND hours_estimated < 10;
DELETE FROM project_members WHERE role = 'Intern';
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SLS', 'Building C');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Mike', 'Ross', 'mike.r@corp.com', '2022-02-20');
INSERT INTO projects (name, status, priority) VALUES ('Legacy Cleanup', 'Paused', 3);
INSERT INTO project_tasks (project_id, task_name, status, hours_estimated) VALUES (3, 'Backup Database', 'Open', 15.00);
UPDATE employees SET department_id = 1 WHERE email = 'john.doe@corp.com';
UPDATE employees SET department_id = 1 WHERE email = 'jane.smith@corp.com';
UPDATE projects SET manager_id = 1 WHERE name = 'Migration Alpha';
UPDATE projects SET manager_id = 2 WHERE name = 'Cloud Shift';
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 1, 'Admin');
UPDATE project_tasks SET notes = 'Need to double check indices' WHERE id = 1;
UPDATE project_tasks SET notes = 'Low priority task' WHERE id = 3;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE project_tasks ALTER COLUMN is_billable SET DEFAULT TRUE;
INSERT INTO departments (name, code, office_location) VALUES ('Legal', 'LGL', 'Building D');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Harvey', 'Specter', 'harvey.s@corp.com', '2019-03-10');
UPDATE departments SET internal_phone = '555-0101' WHERE code = 'ENG';
UPDATE departments SET internal_phone = '555-0102' WHERE code = 'HRD';
UPDATE departments SET internal_phone = '555-0103' WHERE code = 'SLS';
UPDATE departments SET internal_phone = '555-0104' WHERE code = 'LGL';
UPDATE project_tasks SET priority_score = 5 WHERE id = 1;
UPDATE project_tasks SET priority_score = 8 WHERE id = 2;
UPDATE project_tasks SET priority_score = 2 WHERE id = 3;
UPDATE project_tasks SET priority_score = 10 WHERE id = 4;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
INSERT INTO projects (name, status, priority) VALUES ('Automation Phase 1', 'Active', 1);
INSERT INTO project_tasks (project_id, task_name, status, hours_estimated) VALUES (4, 'Write Scripts', 'Active', 100.00);
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id = 3;
UPDATE projects SET region = 'North America' WHERE id = 1;
UPDATE projects SET region = 'Europe' WHERE id = 2;
UPDATE projects SET region = 'APAC' WHERE id = 3;
UPDATE projects SET region = 'Global' WHERE id = 4;
UPDATE departments SET is_remote = TRUE WHERE code = 'HRD';
UPDATE departments SET is_remote = FALSE WHERE code = 'ENG';
UPDATE departments SET is_remote = FALSE WHERE code = 'SLS';
UPDATE departments SET is_remote = TRUE WHERE code = 'LGL';
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
UPDATE project_tasks SET completion_percentage = 100 WHERE status = 'Completed';
UPDATE project_tasks SET completion_percentage = 0 WHERE status != 'Completed';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'Internal' WHERE priority < 2;
UPDATE projects SET category = 'Client' WHERE priority >= 2;
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 3, 'Lead');
UPDATE projects SET manager_id = 3 WHERE name = 'Automation Phase 1';
COMMIT;