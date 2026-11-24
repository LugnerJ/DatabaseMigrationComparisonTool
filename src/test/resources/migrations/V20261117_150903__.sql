DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100),
    details TEXT
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'Sales', 300000.00, 'Chicago');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary_level) VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com', '2020-01-15', 5);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary_level) VALUES (102, 'Bob', 'Jones', 1, 'bob@company.com', '2021-03-22', 4);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary_level) VALUES (103, 'Charlie', 'Brown', 2, 'charlie@company.com', '2019-07-10', 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'InProgress', 101, 1, 'Migrating on-prem to cloud');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority, description) VALUES (2, 'New Website', '2023-06-01', '2023-09-01', 'Planned', 103, 2, 'Internal marketing overhaul');

INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 101, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 102, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (2, 103, 'Project Manager');

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed, assigned_to) VALUES (1001, 1, 'Provision Servers', '2023-02-01', TRUE, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed, assigned_to) VALUES (1002, 1, 'Database Schema Import', '2023-03-01', FALSE, 102);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;

INSERT INTO audit_logs (action_type, table_name, user_name, details, severity_level) VALUES ('INSERT', 'departments', 'admin', 'Initialize Engineering Department', 'LOW');
INSERT INTO audit_logs (action_type, table_name, user_name, details, severity_level) VALUES ('INSERT', 'employees', 'admin', 'Onboarded Alice', 'LOW');
INSERT INTO audit_logs (action_type, table_name, user_name, details, severity_level) VALUES ('UPDATE', 'projects', 'dev_user', 'Updated Cloud Migration status', 'MEDIUM');
INSERT INTO audit_logs (action_type, table_name, user_name, details, severity_level) VALUES ('INSERT', 'project_tasks', 'dev_user', 'Created Database Task', 'LOW');

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE departments SET head_count = 10 WHERE dept_id = 1;
UPDATE departments SET head_count = 5 WHERE dept_id = 2;
UPDATE departments SET head_count = 8 WHERE dept_id = 3;

COMMENT ON TABLE departments IS 'Stores information about organizational departments';
COMMENT ON TABLE employees IS 'Stores core personnel records';
COMMENT ON TABLE projects IS 'Tracks enterprise project milestones';
COMMENT ON TABLE project_members IS 'Many-to-many relationship mapping between employees and projects';
COMMENT ON TABLE project_tasks IS 'Granular task list for each project';
COMMENT ON TABLE audit_logs IS 'System-wide event tracking';

UPDATE audit_logs SET severity_level = 'HIGH' WHERE action_type = 'UPDATE';
UPDATE audit_logs SET severity_level = 'LOW' WHERE severity_level IS NULL;