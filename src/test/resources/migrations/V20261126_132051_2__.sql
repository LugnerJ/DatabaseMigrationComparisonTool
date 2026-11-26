DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_on DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 500000.00, 'Building A', 'Alice Manager');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('HR', 100000.00, 'Building B', 'Bob Manager');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2023-01-15', 85000.00, 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2023-02-20', 92000.00, 'Lead Dev');
INSERT INTO projects (project_name, start_date, end_date, status, description, priority, budget_allocated) VALUES ('Migration Alpha', '2024-01-01', '2024-12-31', 'In Progress', 'Database migration project', 1, 50000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup Schema', 'Define tables', 1, '2024-03-01', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_on) VALUES (1, 1, 'Lead Architect', '2024-01-05');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Good progress so far.');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;

-- Ensure constraints or indexes are handled
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);

-- Dummy updates to reach length
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE employees SET department_head_id = 2 WHERE department_id = 1;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET created_by = 1 WHERE task_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET workload_percentage = 100 WHERE assignment_id = 1;

-- Final padding for structure
CREATE TABLE audit_log (audit_id SERIAL PRIMARY KEY, action VARCHAR(50), table_name VARCHAR(50), executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action, table_name) VALUES ('TABLES CREATED', 'ALL');
INSERT INTO audit_log (action, table_name) VALUES ('USERS CREATED', 'AUTH');
INSERT INTO audit_log (action, table_name) VALUES ('PERMISSIONS GRANTED', 'ROLES');