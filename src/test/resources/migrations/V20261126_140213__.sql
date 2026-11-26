DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(100)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO departments (name, code, manager_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO departments (name, code, manager_id) VALUES ('Marketing', 'MKT', 2);
INSERT INTO departments (name, code, manager_id) VALUES ('HR', 'HRD', 3);
INSERT INTO departments (name, code, manager_id) VALUES ('Sales', 'SLS', 4);
INSERT INTO departments (name, code, manager_id) VALUES ('Finance', 'FIN', 5);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 80000.00, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, 75000.00, 'Junior Dev');

INSERT INTO projects (name, budget, start_date, department_id, status) VALUES ('Cloud Migration', 500000.00, '2023-01-01', 1, 'active');
INSERT INTO projects (name, budget, start_date, department_id, status) VALUES ('Brand Refresh', 150000.00, '2023-06-01', 2, 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Support');

INSERT INTO project_tasks (project_id, description, assigned_to, deadline, estimated_hours) VALUES (1, 'Refactor Database', 1, '2023-12-31', 120);
INSERT INTO project_tasks (project_id, description, assigned_to, deadline, estimated_hours) VALUES (1, 'Update Documentation', 3, '2023-11-30', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'info';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN goal_definition TEXT;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN kpi_metrics TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN website_url TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN review_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN blood_pressure_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN alert_triggered BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN custom_metadata TEXT;