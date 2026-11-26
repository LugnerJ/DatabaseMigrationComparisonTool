DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_desc TEXT,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-WEST');
INSERT INTO departments VALUES (2, 'Sales', 'US-EAST');
INSERT INTO departments VALUES (3, 'HR', 'US-WEST');
INSERT INTO departments VALUES (4, 'Marketing', 'EU-NORTH');
INSERT INTO departments VALUES (5, 'Finance', 'US-EAST');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice@corp.com', '2020-01-15', 85000);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 2, 'bob@corp.com', '2021-03-22', 65000);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 1, 'charlie@corp.com', '2022-05-10', 95000);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 3, 'diana@corp.com', '2019-11-02', 70000);
INSERT INTO employees VALUES (105, 'Evan', 'Wright', 2, 'evan@corp.com', '2023-08-14', 60000);

INSERT INTO projects VALUES (1, 'Cloud Migration', 500000, '2024-01-01', '2024-12-31');
INSERT INTO projects VALUES (2, 'Market Expansion', 250000, '2024-02-01', '2024-06-30');
INSERT INTO projects VALUES (3, 'Security Audit', 100000, '2024-03-01', '2024-05-01');

INSERT INTO tasks VALUES (1001, 1, 101, 'Configure VPC', 1, 'In Progress');
INSERT INTO tasks VALUES (1002, 1, 103, 'Deploy Kubernetes', 1, 'Pending');
INSERT INTO tasks VALUES (1003, 2, 102, 'Analyze Market Data', 2, 'Completed');
INSERT INTO tasks VALUES (1004, 3, 101, 'Patch Servers', 1, 'In Progress');

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead');
INSERT INTO project_assignments VALUES (2, 103, 1, 'Developer');
INSERT INTO project_assignments VALUES (3, 102, 2, 'Analyst');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

UPDATE departments SET budget_limit = 1000000 WHERE dept_id = 1;
UPDATE departments SET budget_limit = 500000 WHERE dept_id = 2;
UPDATE departments SET budget_limit = 300000 WHERE dept_id = 3;

UPDATE projects SET status = 'Active' WHERE project_id IN (1, 2, 3);

UPDATE tasks SET due_date = '2024-12-31' WHERE task_id = 1001;
UPDATE tasks SET due_date = '2024-12-31' WHERE task_id = 1002;
UPDATE tasks SET due_date = '2024-06-30' WHERE task_id = 1003;
UPDATE tasks SET due_date = '2024-05-01' WHERE task_id = 1004;

UPDATE project_assignments SET hours_allocated = 40 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_allocated = 40 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_allocated = 20 WHERE assignment_id = 3;

GRANT manager_role TO analyst_user;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config VALUES ('VERSION', '1.0.0');
INSERT INTO system_config VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_config VALUES ('MAX_CONNECTIONS', '100');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_log ADD COLUMN performed_by VARCHAR(50);

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 102 WHERE dept_id = 2;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;

INSERT INTO audit_log (event_type, performed_by) VALUES ('INIT_MIGRATION', 'SYSTEM');
INSERT INTO audit_log (event_type, performed_by) VALUES ('ADD_TABLES', 'SYSTEM');
INSERT INTO audit_log (event_type, performed_by) VALUES ('SEED_DATA', 'SYSTEM');
INSERT INTO audit_log (event_type, performed_by) VALUES ('GRANT_PERMISSIONS', 'SYSTEM');

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_desc SET NOT NULL;

CREATE TABLE vendor_contacts (
    vendor_id INTEGER PRIMARY KEY,
    vendor_name VARCHAR(100),
    contact_email VARCHAR(100),
    contract_start DATE
);

INSERT INTO vendor_contacts VALUES (1, 'CloudProvider Inc', 'support@cloud.com', '2023-01-01');
INSERT INTO vendor_contacts VALUES (2, 'OfficeSupplies Ltd', 'sales@officesup.com', '2023-06-01');