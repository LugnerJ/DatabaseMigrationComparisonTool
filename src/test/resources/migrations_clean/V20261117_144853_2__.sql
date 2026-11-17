DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    base_salary NUMERIC(12, 2),
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_on DATE,
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS funding_source VARCHAR(200);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(6, 2);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS actual_hours NUMERIC(6, 2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS version_id INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percentage NUMERIC(5, 2);
INSERT INTO departments (name, location_code, budget_limit, internal_code) VALUES ('Engineering', 'HQ', 5000000.00, 'ENG-01');
INSERT INTO departments (name, location_code, budget_limit, internal_code) VALUES ('Marketing', 'US', 2000000.00, 'MKT-01');
INSERT INTO employees (first_name, last_name, email, department_id, base_salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, base_salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha System', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta Platform', 'Planned', 2);
INSERT INTO tasks (project_id, assigned_to, description, status) VALUES (1, 1, 'Initial Database Setup', 'Open');
INSERT INTO tasks (project_id, assigned_to, description, status) VALUES (1, 2, 'API Endpoint Creation', 'In Progress');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Database schema finalized', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Work started on auth endpoints', 2);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100.00);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (2, 1, 'Backend Dev', 100.00);
UPDATE tasks SET estimated_hours = 40.00 WHERE id = 1;
UPDATE tasks SET estimated_hours = 80.00 WHERE id = 2;
UPDATE employees SET employment_type = 'Full-Time' WHERE id = 1;
UPDATE employees SET employment_type = 'Full-Time' WHERE id = 2;
UPDATE departments SET internal_code = 'ENG-01-A' WHERE id = 1;
UPDATE projects SET funding_source = 'Capital Budget' WHERE id = 1;
UPDATE projects SET region_code = 'NA' WHERE id = 1;
UPDATE task_comments SET is_internal = TRUE WHERE id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE employee_id = 1;