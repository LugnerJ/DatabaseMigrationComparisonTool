DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_region VARCHAR(100),
    department_head_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    office_building_number INTEGER,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(255),
    project_phase VARCHAR(50),
    is_internal BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    complexity_score INTEGER,
    dependency_id INTEGER REFERENCES tasks(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hourly_rate_override INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    record_id INTEGER,
    performed_by INTEGER REFERENCES employees(id),
    execution_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    system_version_info VARCHAR(50),
    ip_address VARCHAR(45)
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN meta_data TEXT;
ALTER TABLE departments ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE audit_logs ADD COLUMN transaction_hash VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_column_list TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN custom_property_a VARCHAR(255);
ALTER TABLE departments ADD COLUMN custom_property_b VARCHAR(255);
ALTER TABLE departments ADD COLUMN custom_property_c VARCHAR(255);
ALTER TABLE employees ADD COLUMN custom_field_one VARCHAR(255);
ALTER TABLE employees ADD COLUMN custom_field_two VARCHAR(255);
ALTER TABLE employees ADD COLUMN custom_field_three VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id_ext VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_org VARCHAR(100);
ALTER TABLE tasks ADD COLUMN urgency_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_set_required VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100)