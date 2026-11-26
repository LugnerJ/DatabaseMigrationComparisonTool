DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_by VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO roles (role_name, access_level) VALUES ('Manager', 5), ('Developer', 3), ('Analyst', 2);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00), ('Data Science', 'Building B', 300000.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN author VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assign ON tasks(assigned_to);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_audit_action ON audit_logs(action_type);
CREATE INDEX idx_role_name ON roles(role_name);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_proj ON project_assignments(project_id);

INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 1);
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 3);
INSERT INTO projects (project_name, start_date, priority_level) VALUES ('Infrastructure Upgrade', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, priority_level) VALUES ('Data Pipeline', '2023-02-01', 2);
INSERT INTO tasks (project_id, task_description, assigned_to) VALUES (1, 'Setup DB Servers', 1);
INSERT INTO tasks (project_id, task_description, assigned_to) VALUES (2, 'Define Schema', 2);
INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (2, 2, 80);
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO task_comments (task_id, comment_text, author) VALUES (1, 'Initial setup complete', 'John Doe');
INSERT INTO task_comments (task_id, comment_text, author) VALUES (2, 'Drafting schemas now', 'Jane Smith');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);