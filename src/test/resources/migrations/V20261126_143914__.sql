DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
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
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(20),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_by INTEGER REFERENCES employees(emp_id),
    notes TEXT,
    is_locked BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT ON tasks TO developer_role;
GRANT INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 300000);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000, 'Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000, 'Recruiter');

INSERT INTO projects (title, description, priority) VALUES ('Migration Alpha', 'Database upgrade', 3);
INSERT INTO projects (title, description, priority) VALUES ('Frontend Redesign', 'UI overhaul', 2);

INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (1, 'Schema design', 'In Progress', 1);
INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (1, 'Data migration', 'Pending', 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Still working on constraints');

INSERT INTO project_assignments (project_id, assigned_by, notes) VALUES (1, 1, 'Strict deadline');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6,2);
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE project_members ADD COLUMN current_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN internal_audit_ref VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;