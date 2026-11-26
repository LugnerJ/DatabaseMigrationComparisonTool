DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS logs;
DROP TABLE IF EXISTS audit_trail;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    birth_date DATE,
    is_manager BOOLEAN DEFAULT FALSE,
    skills TEXT[]
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_name VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_assignments, logs, audit_trail TO app_user;
GRANT SELECT ON departments, employees, projects, project_assignments TO report_viewer;
INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 5000000.00, 'New York');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 2000000.00, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, job_title, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', 'Developer', 85000, 1);
INSERT INTO employees (first_name, last_name, email, job_title, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Manager', 95000, 1);
INSERT INTO projects (title, description, status, priority_level) VALUES ('Alpha', 'Core infrastructure', 'In Progress', 1);
INSERT INTO projects (title, description, status, priority_level) VALUES ('Beta', 'Client portal', 'Planning', 2);
INSERT INTO project_assignments (employee_id, project_id, role_in_project) VALUES (1, 1, 'Backend');
INSERT INTO project_assignments (employee_id, project_id, role_in_project) VALUES (2, 1, 'Lead');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'System migration completed successfully');
INSERT INTO audit_trail (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_trail (table_name, action_type, user_name) VALUES ('departments', 'INSERT', 'admin');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN manager_assigned_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN requires_confidentiality BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_audit_table ON audit_trail(table_name);
CREATE INDEX idx_logs_level ON logs(log_level);
CREATE INDEX idx_emp_lastname ON employees(last_name);
CREATE INDEX idx_proj_priority ON projects(priority_level);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_assignments_proj ON project_assignments(project_id);
INSERT INTO logs (log_level, message) VALUES ('DEBUG', 'Indexes created');
INSERT INTO audit_trail (table_name, action_type, user_name) VALUES ('all', 'INDEX_CREATION', 'admin');
ALTER TABLE logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_trail ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trail ADD COLUMN source_ip VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_assignments ADD COLUMN effort_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;