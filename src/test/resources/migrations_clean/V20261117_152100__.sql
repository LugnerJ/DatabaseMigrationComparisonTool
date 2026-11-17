DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20)
);

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON employees TO staff_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 1, 95000, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 1, 85000, '2021-03-22', 'Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 2, 70000, '2019-11-10', 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES ('David', 'Davis', 'david.d@corp.com', 3, 65000, '2022-05-05', 'HR Generalist');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES ('Eve', 'Evans', 'eve.e@corp.com', 4, 80000, '2018-08-12', 'Financial Analyst');

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, description) VALUES ('Infrastructure Upgrade', '2023-01-01', '2023-12-31', 1, 1, 'Upgrading core network servers');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, description) VALUES ('Marketing Campaign', '2023-02-01', '2023-06-01', 2, 3, 'Q2 global outreach');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, description) VALUES ('Benefit Review', '2023-03-01', '2023-09-01', 3, 4, 'Annual employee benefit audit');

INSERT INTO project_members (project_id, emp_id, role_name, joined_date) VALUES (1, 1, 'Manager', '2023-01-01');
INSERT INTO project_members (project_id, emp_id, role_name, joined_date) VALUES (1, 2, 'Developer', '2023-01-10');
INSERT INTO project_members (project_id, emp_id, role_name, joined_date) VALUES (2, 3, 'Lead', '2023-02-01');
INSERT INTO project_members (project_id, emp_id, role_name, joined_date) VALUES (3, 4, 'Coordinator', '2023-03-01');

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status) VALUES (1, 'Install Routers', 2, '2023-04-01', 'Pending');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status) VALUES (1, 'Firewall Config', 1, '2023-05-01', 'Completed');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status) VALUES (2, 'Social Media Ads', 3, '2023-04-15', 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status) VALUES (3, 'Survey Analysis', 4, '2023-06-01', 'Pending');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status) VALUES (2, 'Email Blast', 3, '2023-05-20', 'Pending');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN certification_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20) DEFAULT 'Draft';
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_building_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20) DEFAULT 'Read';
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_ref INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(20);