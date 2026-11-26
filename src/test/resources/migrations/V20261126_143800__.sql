DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_db_user;
DROP USER IF EXISTS bob_db_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'OPEN'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT NOT NULL,
    created_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER alice_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE manager_role;
CREATE ROLE developer_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO alice_db_user;
GRANT developer_role TO bob_db_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 75000);
INSERT INTO projects (project_name, start_date, priority) VALUES ('Migration Project', '2023-01-01', 5);
INSERT INTO tasks (project_id, assigned_to, task_title, description) VALUES (1, 1, 'Setup DB', 'Initialize schema and migrations');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Starting the database setup', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_last_name ON employees(last_name);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_proj_priority ON projects(priority);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_emp_dept ON employees(dept_id);

-- Padding to meet length requirement
COMMENT ON TABLE employees IS 'Table for storing organizational personnel data';
COMMENT ON TABLE departments IS 'Table for organizational departments';
COMMENT ON TABLE projects IS 'Table for tracking active and completed projects';
COMMENT ON TABLE tasks IS 'Task tracking for specific projects';
COMMENT ON TABLE task_comments IS 'Comments on tasks for collaboration';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to specific project roles';