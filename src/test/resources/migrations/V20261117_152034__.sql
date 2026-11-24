DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_status_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_status VARCHAR(50),
    new_status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_status_history TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON tasks TO staff_user;
GRANT SELECT ON task_comments TO staff_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'London', 2000000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Paris', 1000000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 85000, 'DevOps Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'Marketing Lead');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (2, 'Brand Overhaul', '2023-06-01', '2023-12-31', 'Planning', 2);

INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (501, 1, 101, 'Setup CI/CD', 'Configure pipeline for AWS', '2023-03-01', 40);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (502, 1, 102, 'Database Migration', 'Migrate schema to RDS', '2023-04-01', 60);

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (901, 501, 'Pipeline is ready for review', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (902, 501, 'Looks good, merging now', 102);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Technical Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 1, 102, 'Infrastructure Specialist');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN hr_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);