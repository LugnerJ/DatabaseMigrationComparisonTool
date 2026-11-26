DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS admin_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT ON project_logs TO dev_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000.00);
INSERT INTO projects (title, status, deadline, department_id) VALUES ('Database Migration', 'IN_PROGRESS', '2025-12-31', 1);
INSERT INTO projects (title, status, deadline, department_id) VALUES ('Campaign Launch', 'PLANNED', '2025-06-30', 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'DBA');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_logs (project_id, message) VALUES (1, 'Project initialized');
INSERT INTO project_logs (project_id, message) VALUES (2, 'Project scope defined');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
INSERT INTO departments (name, code, budget, location, manager_id, floor_number, contact_email, is_remote_friendly) VALUES ('Sales', 'SAL', 300000.00, 'Building A', 1, 2, 'sales@company.com', TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name, phone_number, address, emergency_contact, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 110000.00, 'Marie', '555-0101', '123 Main St', 'Bruce Wayne', 'Director');
INSERT INTO projects (title, status, deadline, department_id, priority, description, estimated_hours, actual_hours, cost_center) VALUES ('Q3 Sales Push', 'ACTIVE', '2025-09-30', 3, 1, 'Drive revenue up', 500, 150, 'CC-99');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Owner');
INSERT INTO project_logs (project_id, message) VALUES (3, 'Log entry for new project');
ALTER TABLE project_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN actor_id INTEGER;
ALTER TABLE project_logs ADD COLUMN system_component VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
UPDATE project_logs SET severity = 'INFO', actor_id = 1, system_component = 'DB_ENGINE', request_id = 'REQ-001', ip_address = '127.0.0.1';
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER;
ALTER TABLE project_members ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_members ADD COLUMN reporter_id INTEGER;
UPDATE project_members SET hours_worked = 40, completion_percentage = 10, notes = 'Initial phase', last_updated = CURRENT_TIMESTAMP, reporter_id = 1;