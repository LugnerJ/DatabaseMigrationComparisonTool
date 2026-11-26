DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code CHAR(5) NOT NULL,
    office_location VARCHAR(200),
    established_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    total_estimated_hours INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    client_name VARCHAR(100),
    contract_value INTEGER,
    internal_ref_code VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    comments TEXT,
    complexity_score INTEGER,
    estimated_cost INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG01', 'Building A', '2020-01-01', 500000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'MKT02', 'Building B', '2020-02-01', 250000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '555-0101', '2020-03-01', 95000, 1, 'Senior Engineer', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '555-0102', '2020-04-01', 85000, 1, 'Junior Engineer', FALSE, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 2000, 101, 'Global Corp', 100000, 'REF-001');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Audit Infrastructure', 101, '2023-06-01', FALSE, 'High', 'Review all server instances', 8, 5000);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Update Security', 102, '2023-07-01', FALSE, 'Medium', 'Apply security patches', 5, 2000);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Deploy API', 101, '2023-08-01', FALSE, 'High', 'Deployment phase 1', 9, 8000);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Clean up DB', 102, '2023-09-01', FALSE, 'Low', 'Remove dead records', 3, 1000);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Performance Test', 101, '2023-10-01', FALSE, 'Medium', 'Load testing', 6, 3000);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Client Sync', 101, '2023-11-01', FALSE, 'Low', 'Weekly update', 2, 500);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Final Docs', 102, '2023-12-01', FALSE, 'Low', 'Documentation', 4, 1000);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Handover', 101, '2023-12-15', FALSE, 'High', 'Final signoff', 7, 2000);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Bug Fix 1', 102, '2023-12-20', FALSE, 'High', 'Fixing login error', 6, 1500);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Bug Fix 2', 102, '2023-12-25', FALSE, 'Medium', 'Fixing timeout issue', 5, 1200);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, severity_level, comments, complexity_score, estimated_cost) VALUES (5001, 'Final Report', 101, '2023-12-30', FALSE, 'Low', 'Project closure', 3, 500);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE project_tasks ALTER COLUMN severity_level SET DEFAULT 'Medium';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN is_manager SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;