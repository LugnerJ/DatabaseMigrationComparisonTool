DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS auditor_user;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER,
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    emergency_contact VARCHAR(100),
    home_address TEXT,
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assigned_at DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON employees TO auditor_user;

INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO projects (title, description, status) VALUES ('Database Migration', 'Migrate production server', 'in_progress');
INSERT INTO projects (title, description, status) VALUES ('UI Redesign', 'Update frontend components', 'planned');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_tasks RENAME COLUMN task_name TO description;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_ids INTEGER[];
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN revenue_goal NUMERIC(15, 2);
ALTER TABLE employee_profiles ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT[];
ALTER TABLE projects ADD COLUMN deadline_extension_date DATE;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(200);
ALTER TABLE employee_profiles ADD COLUMN reference_link TEXT;
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE employees ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE employee_profiles ADD COLUMN salary_expectation NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE employee_profiles ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN machine_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN technology_stack TEXT[];
ALTER TABLE employee_profiles ADD COLUMN hobby_list TEXT[];
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employee_profiles ADD COLUMN volunteer_activity TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employees ADD COLUMN emergency_relationship VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE employees ADD COLUMN is_remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE employee_profiles ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN source_code_repo TEXT;
ALTER TABLE departments ADD COLUMN web_page_url TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_token VARCHAR(100);
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN current_manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_balance INTEGER;
ALTER TABLE projects ADD COLUMN test_plan_url TEXT;
ALTER TABLE departments ADD COLUMN administrative_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN label_tags TEXT[];
ALTER TABLE employees ADD COLUMN signature_data TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN security_clearance_date DATE;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER