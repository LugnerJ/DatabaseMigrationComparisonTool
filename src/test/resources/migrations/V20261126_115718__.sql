DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS user_activity_logs;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user_new;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country_code CHAR(2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE categories (
    cat_id INTEGER PRIMARY KEY,
    cat_label VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    cat_id INTEGER REFERENCES categories(cat_id)
);

CREATE TABLE user_activity_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50),
    action_performed TEXT,
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50)
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER app_user_new WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;

GRANT analyst_role TO app_user_new;

INSERT INTO office_locations (location_id, location_name, city, country_code) VALUES (1, 'HQ', 'New York', 'US');
INSERT INTO office_locations (location_id, location_name, city, country_code) VALUES (2, 'Branch Office', 'London', 'UK');
INSERT INTO office_locations (location_id, location_name, city, country_code) VALUES (3, 'Development Center', 'Berlin', 'DE');
INSERT INTO office_locations (location_id, location_name, city, country_code) VALUES (4, 'Sales Hub', 'Tokyo', 'JP');
INSERT INTO office_locations (location_id, location_name, city, country_code) VALUES (5, 'Support Center', 'Toronto', 'CA');

INSERT INTO departments (dept_id, dept_name, floor_number, location_id) VALUES (101, 'Engineering', 2, 3);
INSERT INTO departments (dept_id, dept_name, floor_number, location_id) VALUES (102, 'HR', 1, 1);
INSERT INTO departments (dept_id, dept_name, floor_number, location_id) VALUES (103, 'Finance', 3, 1);
INSERT INTO departments (dept_id, dept_name, floor_number, location_id) VALUES (104, 'Sales', 5, 4);
INSERT INTO departments (dept_id, dept_name, floor_number, location_id) VALUES (105, 'Operations', 2, 2);

INSERT INTO categories (cat_id, cat_label, priority_level) VALUES (1, 'Critical', 1);
INSERT INTO categories (cat_id, cat_label, priority_level) VALUES (2, 'High', 2);
INSERT INTO categories (cat_id, cat_label, priority_level) VALUES (3, 'Medium', 3);
INSERT INTO categories (cat_id, cat_label, priority_level) VALUES (4, 'Low', 4);
INSERT INTO categories (cat_id, cat_label, priority_level) VALUES (5, 'Maintenance', 5);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 500000.00, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (2, 'Cloud Transition', '2023-06-01', '2024-06-01', 750000.00, 'PLANNING');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (3, 'Network Security Audit', '2023-02-01', '2023-08-01', 250000.00, 'COMPLETED');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (4, 'Employee Portal Revamp', '2023-09-01', '2024-09-01', 300000.00, 'PLANNING');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (5, 'Q4 Financial Report', '2023-10-01', '2024-01-15', 100000.00, 'IN_PROGRESS');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000.00, 101);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (2, 'Jane', 'Smith', 'j.smith@company.com', '2019-03-22', 92000.00, 101);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (3, 'Alice', 'Brown', 'a.brown@company.com', '2021-07-10', 78000.00, 102);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (4, 'Bob', 'Wilson', 'b.wilson@company.com', '2018-11-05', 88000.00, 103);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (5, 'Charlie', 'Davis', 'c.davis@company.com', '2022-02-20', 72000.00, 104);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, cat_id) VALUES (1, 1, 'Analyze legacy schema', 1, '2023-03-01', TRUE, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, cat_id) VALUES (2, 1, 'Draft target architecture', 2, '2023-04-01', FALSE, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, cat_id) VALUES (3, 3, 'Perform penetration testing', 1, '2023-06-15', TRUE, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, cat_id) VALUES (4, 5, 'Consolidate Q3 data', 4, '2023-11-01', FALSE, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, cat_id) VALUES (5, 4, 'Gather user requirements', 3, '2023-12-01', FALSE, 2);

ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;