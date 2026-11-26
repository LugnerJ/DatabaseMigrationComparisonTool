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
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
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

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_trail VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE departments ADD COLUMN capacity INTEGER;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_hours_budgeted FLOAT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_control_repo VARCHAR(255);

ALTER TABLE project_members ADD COLUMN hours_allocated FLOAT;
ALTER TABLE project_members ADD COLUMN daily_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN seniority_level VARCHAR(30);
ALTER TABLE project_members ADD COLUMN skills_required TEXT;
ALTER TABLE project_members ADD COLUMN feedback_score FLOAT;

ALTER TABLE project_tasks ADD COLUMN estimated_days FLOAT;
ALTER TABLE project_tasks ADD COLUMN actual_days FLOAT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'San Francisco', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Berlin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Tokyo', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 90000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.b@example.com', '2021-06-10', 80000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'Bob', 'White', 'bob.w@example.com', '2022-09-05', 75000.00, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Charlie', 'Green', 'charlie.g@example.com', '2023-01-20', 60000.00, 5);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (2, 'Beta', '2023-02-15', '2024-02-15', 'Planning', 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (3, 'Gamma', '2023-04-01', '2023-10-01', 'Active', 103);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (4, 'Delta', '2023-06-01', '2024-06-01', 'On Hold', 104);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (5, 'Epsilon', '2023-07-01', '2025-07-01', 'Active', 105);

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (1, 1, 'Database Design', 1, 101, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (2, 1, 'API Development', 2, 102, '2023-04-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (3, 2, 'Research', 3, 103, '2023-05-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (4, 3, 'Campaign Setup', 1, 104, '2023-06-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (5, 5, 'Server Migration', 2, 105, '2023-08-01 17:00:00');

ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO company_employees;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE project_members RENAME TO company_project_members;
ALTER TABLE project_tasks RENAME TO company_project_tasks;

ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_employees ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE company_projects ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE company_project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE company_project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;

UPDATE company_departments SET is_active = TRUE WHERE dept_id > 0;
UPDATE company_employees SET is_full_time = TRUE WHERE emp_id > 0;
UPDATE company_projects SET priority_rank = 5 WHERE project_id > 0;
UPDATE company_project_members SET is_lead = FALSE WHERE member_id >= 0;
UPDATE company_project_tasks SET is_recurring = FALSE WHERE task_id >= 0;

ALTER TABLE company_employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE company_projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE company_project_tasks ALTER COLUMN priority SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE company_project_members ALTER COLUMN role SET NOT NULL;

ANALYZE company_departments;
ANALYZE company_employees;
ANALYZE company_projects;
ANALYZE company_project_members;
ANALYZE company_project_tasks;