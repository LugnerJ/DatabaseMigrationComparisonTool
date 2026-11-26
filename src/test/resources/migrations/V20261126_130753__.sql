DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_rank INTEGER,
    project_status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_description TEXT,
    due_date DATE,
    completion_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    task_priority VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    joined_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT manager_role TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-15', 5, TRUE);
INSERT INTO employees VALUES (102, 'Bob Jones', 'bob@company.com', 1, '2021-03-22', 4, TRUE);
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In-Progress');
INSERT INTO project_milestones VALUES (1, 500, 'Initial Planning', '2023-02-01', 100);
INSERT INTO project_tasks VALUES (1001, 500, 101, 'Setup VPC', 'High', 40);
INSERT INTO task_comments VALUES (9999, 1001, 102, 'VPC configuration looks correct.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (10, 500, 101, 'Lead Architect', '2023-01-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_proj_status ON projects(project_status);

ALTER TABLE departments RENAME COLUMN office_location TO campus_site;
ALTER TABLE employees RENAME COLUMN hire_date TO start_date;
ALTER TABLE projects RENAME COLUMN project_title TO title;
ALTER TABLE project_milestones RENAME COLUMN milestone_description TO details;
ALTER TABLE project_tasks RENAME COLUMN task_name TO name;
ALTER TABLE task_comments RENAME COLUMN comment_body TO content;
ALTER TABLE project_assignments RENAME COLUMN role_assigned TO designation;