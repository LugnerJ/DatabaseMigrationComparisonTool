DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    category VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN feedback TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO projects (title, description, priority) VALUES ('Migration Project', 'Database migration task', 1);
INSERT INTO tasks (project_id, name, complexity_score) VALUES (1, 'Refactor schema', 5);
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-001' WHERE name = 'Human Resources';
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'John';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Jane';
UPDATE projects SET progress_percentage = 10 WHERE title = 'Migration Project';
UPDATE tasks SET estimated_hours = 40 WHERE name = 'Refactor schema';
UPDATE audit_logs SET ip_address = '127.0.0.1' WHERE entity_name = 'employees';
UPDATE project_assignments SET role_name = 'Senior Architect' WHERE role_name = 'Lead Developer';
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('departments', 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('employees', 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, performed_by) VALUES ('project_assignments', 'INSERT', 'admin')