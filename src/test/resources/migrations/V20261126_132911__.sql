DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    severity VARCHAR(50),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT ON project_logs TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN user_id INTEGER;
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
ALTER TABLE task_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, budget, location, floor_number, extension_number) VALUES ('Engineering', 500000.00, 'Building A', 2, 'E100');
INSERT INTO departments (name, budget, location, floor_number, extension_number) VALUES ('Marketing', 250000.00, 'Building B', 1, 'M200');
INSERT INTO departments (name, budget, location, floor_number, extension_number) VALUES ('HR', 100000.00, 'Building C', 3, 'H300');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, phone_number, address) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', '555-0101', '123 Tech St');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, phone_number, address) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', '555-0102', '456 Innovation Ave');
INSERT INTO projects (name, start_date, end_date, manager_id, status, progress_percentage) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 50);
INSERT INTO projects (name, start_date, end_date, manager_id, status, progress_percentage) VALUES ('Security Audit', '2023-06-01', '2023-09-30', 2, 'Pending', 0);
INSERT INTO tasks (project_id, title, description, priority, due_date, estimated_hours) VALUES (1, 'Schema Design', 'Define table structures', 1, '2023-02-01', 40);
INSERT INTO tasks (project_id, title, description, priority, due_date, estimated_hours) VALUES (1, 'Data Import', 'Load historical data', 2, '2023-03-01', 80);
INSERT INTO task_assignments (task_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO task_assignments (task_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Data Engineer', 80);
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Migration started', 'INFO', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Schema initialized', 'INFO', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (2, 'Access restricted', 'WARNING', 2, '192.168.1.5');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (2, 'Audit log cleared', 'INFO', 2, '192.168.1.5');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Data import completed', 'SUCCESS', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Performance tuning started', 'INFO', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (2, 'Security check passed', 'SUCCESS', 2, '192.168.1.5');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Backup created', 'INFO', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Deployment scheduled', 'INFO', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (2, 'Audit report generated', 'INFO', 2, '192.168.1.5');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'System freeze triggered', 'CRITICAL', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Rollback initialized', 'WARNING', 1, '192.168.1.1');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (2, 'Vulnerability scan running', 'INFO', 2, '192.168.1.5');
INSERT INTO project_logs (project_id, log_message, severity, user_id, ip_address) VALUES (1, 'Final deployment successful', 'SUCCESS', 1, '192.168.1.1');