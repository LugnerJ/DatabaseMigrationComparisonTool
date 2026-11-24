DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code CHAR(5),
    budget_code VARCHAR(50),
    head_of_department_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_floor SMALLINT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    manager_id INTEGER,
    phone_extension INTEGER,
    security_clearance_level SMALLINT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status_code VARCHAR(20),
    priority_level SMALLINT,
    budget_allocation NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE,
    weekly_hours_allocated NUMERIC(4, 1),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    priority_order INTEGER,
    phase_name VARCHAR(50),
    notes TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

INSERT INTO departments (department_id, department_name, location_code, budget_code, office_floor) VALUES (1, 'Engineering', 'LOC01', 'BUD-001', 1);
INSERT INTO departments (department_id, department_name, location_code, budget_code, office_floor) VALUES (2, 'Human Resources', 'LOC02', 'BUD-002', 2);

INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2022-01-15', 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00, '2021-03-22', 1, 'Tech Lead');

ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN alternative_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_code_access VARCHAR(50);
ALTER TABLE project_members ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE departments ADD COLUMN branch_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN native_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN area_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN competitive_advantage_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cleaning_service_provider VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_residence_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_residence_address TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN executive_sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason VARCHAR(255);