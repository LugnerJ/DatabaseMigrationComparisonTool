DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    manager_email VARCHAR(255)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES company_departments(id),
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    emergency_contact_name VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255),
    category VARCHAR(50),
    updated_at TIMESTAMP WITH TIME ZONE
);
INSERT INTO companies (name, tax_id) VALUES ('Global Tech Solutions', 'TAX-998877');
INSERT INTO company_departments (company_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO employees (first_name, last_name, department_id) VALUES ('John', 'Doe', 1);
INSERT INTO projects (name, status) VALUES ('Cloud Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup CI/CD', 1);
INSERT INTO audit_logs (action_type, table_name) VALUES ('INSERT', 'projects');
INSERT INTO system_settings (key, value, category) VALUES ('max_connections', '100', 'performance');
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
GRANT SELECT, INSERT ON audit_logs TO service_user_app;
GRANT SELECT ON system_settings TO service_user_app;
ALTER TABLE companies ADD COLUMN website VARCHAR(255);
ALTER TABLE companies ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE companies ADD COLUMN address TEXT;
ALTER TABLE companies ADD COLUMN country VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE companies ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary_grade SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE company_departments ADD COLUMN region VARCHAR(100);
ALTER TABLE companies ADD COLUMN revenue_last_year NUMERIC(20, 2);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE companies ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_notes TEXT;
ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN config_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE companies ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contribution_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE system_settings ADD COLUMN environment_key VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE companies ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN default_value VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN local_time_zone VARCHAR(50)