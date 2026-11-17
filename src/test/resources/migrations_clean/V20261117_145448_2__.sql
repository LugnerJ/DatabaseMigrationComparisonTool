DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    internal_ref_code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'open',
    estimated_hours INT,
    actual_hours INT,
    priority INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INT,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 200000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000.00, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, 'Campaign Manager');
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated, internal_ref_code) VALUES ('Cloud Migration', 'Migrate to AWS', '2023-01-01', 1, 'in-progress', 150000.00, 'PROJ-001');
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated, internal_ref_code) VALUES ('Social Campaign', 'Launch ads', '2023-02-01', 2, 'planned', 50000.00, 'PROJ-002');
INSERT INTO tasks (project_id, assigned_to, title, due_date, status, estimated_hours, priority) VALUES (1, 1, 'Setup VPC', '2023-01-15', 'completed', 20, 1);
INSERT INTO tasks (project_id, assigned_to, title, due_date, status, estimated_hours, priority) VALUES (1, 2, 'Configure CI/CD', '2023-01-20', 'in-progress', 40, 1);
INSERT INTO tasks (project_id, assigned_to, title, due_date, status, estimated_hours, priority) VALUES (2, 3, 'Create assets', '2023-02-15', 'open', 30, 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risks TEXT;
ALTER TABLE projects ADD COLUMN milestones TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN qa_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN financial_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN language_support VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN feedback_score INT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN query_params TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code INT;
ALTER TABLE audit_logs ADD COLUMN latency_ms INT;
ALTER TABLE audit_logs ADD COLUMN host_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
COMMIT;