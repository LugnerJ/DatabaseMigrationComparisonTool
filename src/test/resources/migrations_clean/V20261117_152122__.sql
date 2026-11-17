DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS config_settings;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    address VARCHAR(500),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    social_security_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE access_logs (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    action_performed VARCHAR(255)
);

CREATE TABLE config_settings (
    key_name VARCHAR(100) PRIMARY KEY,
    value_data TEXT,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 1);

INSERT INTO projects (name, manager_id, budget, start_date) VALUES ('Alpha Project', 1, 50000.00, '2023-01-01');
INSERT INTO projects (name, manager_id, budget, start_date) VALUES ('Beta Project', 3, 75000.00, '2023-02-01');

INSERT INTO project_tasks (project_id, task_name, description, priority, status) VALUES (1, 'Setup DB', 'Initialize primary database', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_name, description, priority, status) VALUES (1, 'Migrate Data', 'Perform data migration', 2, 'Pending');

INSERT INTO config_settings (key_name, value_data, description) VALUES ('MAINTENANCE_MODE', 'false', 'Global system maintenance status');
INSERT INTO config_settings (key_name, value_data, description) VALUES ('MAX_RETRIES', '5', 'Max retry limit for background tasks');
INSERT INTO config_settings (key_name, value_data, description) VALUES ('REPORT_EMAIL', 'admin@corp.com', 'System reports destination');

ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_log_time ON access_logs(access_time);
CREATE INDEX idx_department_code ON departments(code);

INSERT INTO access_logs (username, action_performed) VALUES ('admin', 'Created database schema');
INSERT INTO access_logs (username, action_performed) VALUES ('admin', 'Inserted seed data');
INSERT INTO access_logs (username, action_performed) VALUES ('admin', 'Applied table alterations');
INSERT INTO access_logs (username, action_performed) VALUES ('admin', 'Added index optimizations');
INSERT INTO access_logs (username, action_performed) VALUES ('admin', 'Configured user permissions');