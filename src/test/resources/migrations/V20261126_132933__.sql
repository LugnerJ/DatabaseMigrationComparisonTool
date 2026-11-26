DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    biography TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 5000000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 2000000.00, 'San Francisco');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'HR', 500000.00, 'Chicago');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 92000.00, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 'Planned');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, priority_level) VALUES (1001, 501, 'Setup Terraform modules', 101, '2023-02-15', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, priority_level) VALUES (1002, 501, 'Review database schema', 102, '2023-02-20', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, priority_level) VALUES (1003, 502, 'Design new logo', 103, '2023-07-01', 2);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5001, 1001, 101, 'Starting work on infra.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5002, 1001, 102, 'Reviewing modules now.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5003, 1002, 102, 'Database schema looks efficient.');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (9001, 501, 101, 'Lead Architect', '2023-01-02');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (9002, 501, 102, 'DB Engineer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (9003, 502, 103, 'Marketing Lead', '2023-06-01');

INSERT INTO employee_profiles (profile_id, emp_id, biography, skills, linkedin_url) VALUES (1, 101, 'Expert in Cloud systems.', ARRAY['AWS', 'Terraform', 'PostgreSQL'], 'https://linkedin.com/alice');
INSERT INTO employee_profiles (profile_id, emp_id, biography, skills, linkedin_url) VALUES (2, 102, 'Database enthusiast.', ARRAY['PostgreSQL', 'SQL', 'Bash'], 'https://linkedin.com/bob');
INSERT INTO employee_profiles (profile_id, emp_id, biography, skills, linkedin_url) VALUES (3, 103, 'Branding expert.', ARRAY['Adobe', 'Design', 'Strategy'], 'https://linkedin.com/charlie');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contractor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN department_billing_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER[];
ALTER TABLE employee_profiles ADD COLUMN certification_year INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN internal_project_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;