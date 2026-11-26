DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'London');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 'DevOps');
INSERT INTO projects (department_id, project_name, priority) VALUES (1, 'Cloud Migration', 1);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN highest_education VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(200);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN preferred_working_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_working_hours_end TIME;
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN annual_leave_days_total INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days_total INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_last_year DECIMAL(3,2);
ALTER TABLE employees ADD COLUMN bonus_percentage DECIMAL(5,2);
ALTER TABLE employees ADD COLUMN pension_fund_account VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN resignation_notice_period_weeks INTEGER;
ALTER TABLE employees ADD COLUMN resignation_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_expiry TIMESTAMP;
ALTER TABLE employees ADD COLUMN two_factor_secret VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_gym_membership BOOLEAN;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit INTEGER;
ALTER TABLE employees ADD COLUMN training_budget_annual INTEGER;
ALTER TABLE employees ADD COLUMN hardware_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_issued_date DATE;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_evacuation_floor_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_orientation VARCHAR(20);
ALTER TABLE employees ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN mentee_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN;
ALTER TABLE employees ADD COLUMN reports_to_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_workspace_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_level_code INTEGER;
ALTER TABLE employees ADD COLUMN system_role VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_logs_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_public BOOLEAN;
ALTER TABLE employees ADD COLUMN can_approve_expenses BOOLEAN;
ALTER TABLE employees ADD COLUMN expense_limit_daily INTEGER;
ALTER TABLE employees ADD COLUMN preferred_communication_channel VARCHAR(50);
ALTER TABLE employees ADD COLUMN notification_preferences_json TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN current_theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE employees ADD COLUMN auto_save_interval_seconds INTEGER;
ALTER TABLE employees ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP