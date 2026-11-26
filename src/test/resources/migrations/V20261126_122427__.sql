DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    department_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    assigned_lead_id INTEGER,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    assigned_to_id INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO company_departments (dept_name, location_city, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO company_departments (dept_name, location_city, budget) VALUES ('Sales', 'Chicago', 2000000.00);
INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('John', 'Doe', 'j.doe@example.com', 'Senior Dev', 120000.00);
INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('Jane', 'Smith', 'j.smith@example.com', 'Manager', 145000.00);
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('PRJ-001', 'Cloud Migration', '2023-10-01', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Initial Analysis', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Data Backup', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Security Audit', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'User Training', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Documentation', 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN updated_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_reference_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN active_since TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN working_timezone VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN total_staff_count INTEGER;
ALTER TABLE company_departments ADD COLUMN project_count INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN primary_role_id INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor_number INTEGER;
ALTER TABLE employees ADD COLUMN building_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN project_sponsor_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN invoice_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_members ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_notice_period INTEGER;
ALTER TABLE employees ADD COLUMN benefits_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN iso_standard_compliant BOOLEAN;
ALTER TABLE company_departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN assignment_priority INTEGER;
ALTER TABLE project_members ADD COLUMN performance_score_average NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN kit_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN kit_return_date DATE;
ALTER TABLE company_departments ADD COLUMN room_number_limit INTEGER;
ALTER TABLE company_departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN validated_by_user VARCHAR(100)