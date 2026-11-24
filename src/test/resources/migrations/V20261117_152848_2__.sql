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
    code VARCHAR(50) UNIQUE NOT NULL,
    office_location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    commenter_id INT REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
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
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE employees ADD COLUMN preferred_workspace VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_website TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN;
ALTER TABLE employees ADD COLUMN car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_access_card VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN home_address_line1 TEXT;
ALTER TABLE employees ADD COLUMN home_address_line2 TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE employees ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN font_size INTEGER;
ALTER TABLE employees ADD COLUMN enable_notifications BOOLEAN;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN secret_question TEXT;
ALTER TABLE employees ADD COLUMN secret_answer_hash TEXT;
ALTER TABLE employees ADD COLUMN account_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN password_retry_count INTEGER;
ALTER TABLE employees ADD COLUMN is_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE employees ADD COLUMN auto_save_interval INTEGER;
ALTER TABLE employees ADD COLUMN dashboard_layout_json TEXT;
ALTER TABLE employees ADD COLUMN email_signature TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_start_date DATE;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN evaluation_score NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN last_evaluation_date DATE;
ALTER TABLE employees ADD COLUMN next_evaluation_date DATE;
ALTER TABLE employees ADD COLUMN promotion_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN room_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_id INTEGER;
ALTER TABLE employees ADD COLUMN storage_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN uniform_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN pager_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN radio_channel INTEGER;
ALTER TABLE employees ADD COLUMN security_question_index INTEGER;
ALTER TABLE employees ADD COLUMN emergency_evacuation_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN fire_safety_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN sexual_harassment_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN cyber_security_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN diversity_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN project_management_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN leadership_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN technical_debt_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN performance_goals_text TEXT;
ALTER TABLE employees ADD COLUMN personal_development_plan_url TEXT;
ALTER TABLE employees ADD COLUMN notes_on_employee TEXT;
ALTER TABLE employees ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN data_migration_batch_id INTEGER;
ALTER TABLE employees ADD COLUMN sync_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN migration_status VARCHAR(20)