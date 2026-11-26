DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, employees, projects, project_members, project_tasks, task_comments, project_assignments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO manager_role;
GRANT SELECT ON departments, employees TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation INTEGER;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;

INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Engineering', 'New York', 5000000, 'ENG01');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Human Resources', 'London', 1200000, 'HR01');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Marketing', 'Tokyo', 2500000, 'MKT01');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Sales', 'Berlin', 3000000, 'SAL01');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Research', 'Paris', 4500000, 'RES01');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, '2019-11-02', 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'White', 'bwhite@corp.com', 3, '2022-05-10', 68000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 4, '2023-01-08', 72000);

INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Alpha Phase', '2023-01-01', '2023-06-30', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Beta Phase', '2023-07-01', '2023-12-31', 2, 'Planned');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Migration X', '2024-01-01', '2024-03-31', 1, 'Not Started');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Global Expansion', '2024-04-01', '2025-04-01', 3, 'Not Started');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Cleanup Task', '2023-10-01', '2023-10-15', 4, 'Completed');

INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Requirement Analysis', 'Analyze user requirements', 40);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Database Schema', 'Design normalized schema', 60);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'UI Prototyping', 'Create wireframes', 80);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (3, 'Data Extraction', 'Run initial export', 20);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (5, 'Delete logs', 'Clear old logs', 5);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Good start on requirements.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Need more clarity on dependencies.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Normalization looks solid.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Prototype review scheduled for Friday.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Extracting data now.');

INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, employee_id) VALUES (3, 4);
INSERT INTO project_assignments (task_id, employee_id) VALUES (4, 5);
INSERT INTO project_assignments (task_id, employee_id) VALUES (5, 1);

INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (2, 4, 'Designer');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (3, 5, 'Analyst');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (5, 1, 'Maintainer');

GRANT manager_role TO intern_user;
GRANT analyst_role TO intern_user;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_completed SET DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_emp_last_name ON employees(last_name);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(emp_id)