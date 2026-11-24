DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    owner_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255) NOT NULL,
    task_priority VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_duration_days INTEGER,
    actual_duration_days INTEGER,
    deadline DATE,
    notes TEXT,
    created_by INTEGER REFERENCES employees(emp_id),
    verified_at TIMESTAMP,
    internal_reference_code VARCHAR(50)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

INSERT INTO departments (dept_id, dept_name, dept_code, location, budget_allocation) VALUES (1, 'Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget_allocation) VALUES (2, 'Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget_allocation) VALUES (3, 'HR', 'HRM', 'Building C', 100000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Johnson', 'bob@example.com', '2021-03-22', 85000, 'Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Charlie', 'Davis', 'charlie@example.com', '2019-11-05', 75000, 'Marketing Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, status, total_estimated_hours) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 3, 101, 'In Progress', 1200);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, status, total_estimated_hours) VALUES (1002, 'New Website', '2023-06-01', '2023-11-30', 2, 102, 'Planning', 800);

INSERT INTO project_members (member_id, project_id, emp_id, role_description, assigned_date, is_lead) VALUES (5001, 1001, 101, 'Architect', '2023-01-02', TRUE);
INSERT INTO project_members (member_id, project_id, emp_id, role_description, assigned_date, is_lead) VALUES (5002, 1001, 102, 'Coder', '2023-01-02', FALSE);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, task_priority, is_completed, estimated_duration_days, created_by) VALUES (9001, 1001, 102, 'Database Schema Design', 'High', FALSE, 10, 101);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, task_priority, is_completed, estimated_duration_days, created_by) VALUES (9002, 1001, 102, 'API Implementation', 'Medium', FALSE, 15, 101);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, task_priority, is_completed, estimated_duration_days, created_by) VALUES (9003, 1002, 103, 'Brand Assets', 'Low', FALSE, 5, 102);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);