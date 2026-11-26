DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN has_parking_lot BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_frequency VARCHAR(50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN;
ALTER TABLE employees ADD COLUMN office_cube_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);

ALTER TABLE projects ADD COLUMN budget_approved NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_scope_text TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN design_file_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN meeting_frequency_days INTEGER;
ALTER TABLE projects ADD COLUMN client_feedback_rating INTEGER;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE tasks ADD COLUMN dependency_notes TEXT;
ALTER TABLE tasks ADD COLUMN is_client_facing BOOLEAN;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN customer_support_ticket_id VARCHAR(50)