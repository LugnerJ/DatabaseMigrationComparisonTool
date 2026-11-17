DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    location_code VARCHAR(10),
    budget NUMERIC(20, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INT REFERENCES company_departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    priority INT,
    category VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    resource_id INT REFERENCES employees(employee_id),
    allocation_percentage INT,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_user_app;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN operational_region VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(20, 2);
ALTER TABLE projects ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN technical_debt_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_set_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approver_id INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN mailing_address TEXT;
ALTER TABLE company_departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN fiscal_year_start_month INT;
ALTER TABLE company_departments ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN build_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_close_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN work_shift VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_assigned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INT;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(50)