DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    head_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2021-03-22', 72000.50);
INSERT INTO departments (department_name, location_code) VALUES ('Engineering', 'NYC-01');
INSERT INTO departments (department_name, location_code) VALUES ('Marketing', 'LAX-02');
INSERT INTO projects (project_name, budget, department_id) VALUES ('Cloud Migration', 500000.00, 1);
INSERT INTO projects (project_name, budget, department_id) VALUES ('Brand Refresh', 150000.00, 2);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (1, 'Initial Assessment', 3, 40);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (1, 'Data Backup', 2, 20);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (2, 'Design Concepts', 1, 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'EN';
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN has_parking_pass BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN training_completed_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN cert_expiry_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_hours_start TIME;
ALTER TABLE employees ADD COLUMN work_hours_end TIME;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN is_intern BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN annual_bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN total_days_off_allowed INTEGER DEFAULT 25;
ALTER TABLE employees ADD COLUMN current_vacation_balance NUMERIC(5, 1) DEFAULT 0.0;
ALTER TABLE employees ADD COLUMN preferred_communication_channel VARCHAR(50) DEFAULT 'Email';
ALTER TABLE employees ADD COLUMN needs_hardware_upgrade BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_monitor_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN desk_height_adjustable BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_requested_standing_desk BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_zones VARCHAR(500);
ALTER TABLE employees ADD COLUMN is_authorized_remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vpn_account_created BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_issued_corporate_card BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN corporate_card_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_office_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_office_id INTEGER;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN company_car_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN needs_accommodation BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_state VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_zip VARCHAR(20);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN internal_wiki_page_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_directory_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN profile_last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN deactivated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN reactivation_reason TEXT;
ALTER TABLE employees ADD COLUMN entry_exit_audit_log_id INTEGER;
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_key_personnel BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN biometric_id_stored BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN native_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN spoken_languages VARCHAR(255);
ALTER TABLE employees ADD COLUMN highest_education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN major VARCHAR(100)