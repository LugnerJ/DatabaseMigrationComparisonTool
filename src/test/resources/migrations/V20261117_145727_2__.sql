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
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2) DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', 75000.00);

INSERT INTO departments (name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 500000.00, 1);
INSERT INTO departments (name, location, budget, manager_id) VALUES ('Marketing', 'Building B', 250000.00, 2);

INSERT INTO projects (name, description, start_date, end_date, budget_allocated, department_id) VALUES ('Infrastructure Migration', 'Moving servers to cloud', '2024-01-01', '2024-12-31', 150000.00, 1);
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, department_id) VALUES ('Q1 Campaign', 'Brand awareness', '2024-01-15', '2024-04-15', 50000.00, 2);

INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Setup VPC', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 3, 'Migrate DB', 80);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 2, 'Design Banners', 20);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergy_info TEXT;
ALTER TABLE employees ADD COLUMN dietary_preferences VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN last_salary_review DATE;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN working_hours_start TIME;
ALTER TABLE employees ADD COLUMN working_hours_end TIME;
ALTER TABLE employees ADD COLUMN preferred_workspace VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN newsletter_subscription BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_wiki_page TEXT;
ALTER TABLE employees ADD COLUMN personal_bio TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN vacation_balance INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN sick_leave_balance INTEGER DEFAULT 10;
ALTER TABLE employees ADD COLUMN maternity_paternity_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN training_budget NUMERIC(10, 2) DEFAULT 500.00;
ALTER TABLE employees ADD COLUMN annual_bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN pension_fund_rate NUMERIC(5, 2) DEFAULT 5.00;
ALTER TABLE employees ADD COLUMN remote_office_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10, 2) DEFAULT 1000.00;
ALTER TABLE employees ADD COLUMN equipment_budget NUMERIC(10, 2) DEFAULT 200.00;
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN key_access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_communication_channel VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_media_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN stackoverflow_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN medium_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN current_passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN drivers_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN drivers_license_expiry_date DATE;
ALTER TABLE employees ADD COLUMN emergency_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_log_folder_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN custom_theme_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN dark_mode_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN notification_preferences JSON;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio_summary_text TEXT;
ALTER TABLE employees ADD COLUMN emergency_blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_location_coordinates VARCHAR(50);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE employees ADD COLUMN sports_team_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN tea_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN lunch_time_preference TIME;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN average_commute_time_minutes INTEGER DEFAULT 30;
ALTER TABLE employees ADD COLUMN preferred_working_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN focus_time_blocks TEXT;
ALTER TABLE employees ADD COLUMN meeting_availability_windows TEXT;
ALTER TABLE employees ADD COLUMN public_profile_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN status_message VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_banner_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE employees ADD COLUMN reputation_points INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN active_sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN sprint_velocity_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN peer_review_pending BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_history_id INTEGER;
ALTER TABLE employees ADD COLUMN mentorship_focus_area VARCHAR(255);
ALTER TABLE employees ADD COLUMN favorite_programming_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_ide VARCHAR(50);
ALTER TABLE employees ADD COLUMN custom_ssh_key_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN cloud_provider_preference VARCHAR(50)