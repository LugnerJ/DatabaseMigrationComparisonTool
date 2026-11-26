DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    owner_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 101, 'Migrating core services to AWS');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status, due_date, estimated_hours) VALUES (1001, 1, 102, 'Setup VPC', 'In Progress', '2023-02-01 17:00:00', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Finance', 'Building C', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Marketing', 'Building D', 200000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 70000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (104, 3, 'David', 'Miller', 'david@company.com', '2019-11-01', 92000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, description) VALUES (2, 'Q3 Budgeting', '2023-07-01', '2023-09-30', 2, 104, 'Reviewing annual financial spend');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status, due_date, estimated_hours) VALUES (1002, 2, 104, 'Prepare reports', 'Pending', '2023-07-15 09:00:00', 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status, due_date, estimated_hours) VALUES (1003, 1, 101, 'Review security', 'Open', '2023-08-01 12:00:00', 10);

ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN time_logged_total INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Sales', 'Building E', 400000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (105, 5, 'Eve', 'Davis', 'eve@company.com', '2021-08-12', 75000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, description) VALUES (3, 'Market Expansion', '2023-09-01', '2024-09-01', 3, 105, 'Expanding sales presence in Asia');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status, due_date, estimated_hours) VALUES (1004, 3, 105, 'Analyze competitors', 'Open', '2023-10-01 10:00:00', 30);

ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(10);

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (6, 'IT Support', 'Building A', 100000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (106, 6, 'Frank', 'Wilson', 'frank@company.com', '2023-01-05', 65000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, description) VALUES (4, 'Internal Audit', '2023-10-01', '2023-11-01', 2, 106, 'System health check');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status, due_date, estimated_hours) VALUES (1005, 4, 106, 'Check hardware', 'Open', '2023-10-15 15:00:00', 5);

ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (7, 'R&D', 'Building F', 900000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (107, 7, 'Grace', 'Miller', 'grace@company.com', '2022-09-09', 110000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, description) VALUES (5, 'AI Research', '2023-01-01', '2025-01-01', 1, 107, 'Developing proprietary models');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status, due_date, estimated_hours) VALUES (1006, 5, 107, 'Algorithm design', 'Open', '2023-12-31 23:59:59', 500);

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN pension_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;