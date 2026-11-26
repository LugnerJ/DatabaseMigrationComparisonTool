DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_employee_id INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50),
    severity_level INT,
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    employee_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN stack_overflow_id INT;
ALTER TABLE employees ADD COLUMN skill_set_primary VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set_secondary VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_availability BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN office_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number INT;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_license_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE employees ADD COLUMN assigned_mentor_id INT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN rehirable_status BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN testing_phase_duration_days INT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_board_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN confluence_wiki_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_contractor_count INT;
ALTER TABLE projects ADD COLUMN quality_assurance_team_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN user_acceptance_test_date DATE;
ALTER TABLE projects ADD COLUMN sign_off_required BOOLEAN;
ALTER TABLE projects ADD COLUMN data_privacy_compliance BOOLEAN;
ALTER TABLE projects ADD COLUMN security_audit_date DATE;
ALTER TABLE projects ADD COLUMN license_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_period_months INT;
ALTER TABLE projects ADD COLUMN legacy_system_migration BOOLEAN;
ALTER TABLE projects ADD COLUMN technical_debt_index INT;
ALTER TABLE projects ADD COLUMN stakeholder_meeting_frequency VARCHAR(50)