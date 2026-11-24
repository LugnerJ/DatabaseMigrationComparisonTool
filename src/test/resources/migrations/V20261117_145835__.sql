DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code CHAR(5),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_roles (
    role_id SERIAL PRIMARY KEY,
    role_title VARCHAR(100) NOT NULL,
    clearance_level INT,
    base_salary_min INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    role_id INT REFERENCES company_roles(role_id),
    is_manager BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    department_id INT REFERENCES departments(department_id),
    priority_score INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    hours_allocated INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_name VARCHAR(100),
    affected_table VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(100)
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON company_roles TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_user_alpha;
GRANT SELECT ON audit_logs TO service_user_alpha;

GRANT SELECT ON departments TO service_user_beta;
GRANT SELECT ON employees TO service_user_beta;
GRANT SELECT ON company_roles TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;
GRANT SELECT ON project_assignments TO service_user_beta;
GRANT SELECT, INSERT ON audit_logs TO service_user_beta;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE company_roles ADD COLUMN benefits_package TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN promotion_track VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN training_required BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN latency_ms INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN confidential_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN power_consumption_kwh INT;
ALTER TABLE company_roles ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE company_roles ADD COLUMN equipment_budget INT;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE project_assignments ADD COLUMN utilization_rate DECIMAL(5,2);
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN owner_id INT;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE company_roles ADD COLUMN job_grade INT;
ALTER TABLE company_roles ADD COLUMN probation_months INT;
ALTER TABLE audit_logs ADD COLUMN environment_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN commit_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN access_token VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;