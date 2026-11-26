DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    complexity_score INTEGER
);

CREATE TABLE task_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_by VARCHAR(50)
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    log_date DATE,
    hours_worked NUMERIC(5, 2),
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assignment_start_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT ON task_history TO project_manager_user;
GRANT SELECT ON work_logs TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
GRANT SELECT, INSERT ON work_logs TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN national_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_details TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_asset_ids TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN LinkedIn_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN Twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN GitHub_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN Slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN military_service_status BOOLEAN;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN drug_test_date DATE;
ALTER TABLE employees ADD COLUMN training_completion_status BOOLEAN;
ALTER TABLE employees ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN shift_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN annual_leave_balance INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_balance INTEGER;
ALTER TABLE employees ADD COLUMN other_leave_balance INTEGER;
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN policy_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_care_physician VARCHAR(100);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN chronic_conditions TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN office_keys_held BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE employees ADD COLUMN cloud_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN security_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN biography TEXT;
ALTER TABLE employees ADD COLUMN work_interests TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours_total INTEGER;
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_expiry_date DATE;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_office_equipment_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN special_accommodations_required TEXT;
ALTER TABLE employees ADD COLUMN dietary_preferences_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_evacuation_floor_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_work_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_work_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_assignment_count INTEGER;
ALTER TABLE employees ADD COLUMN remote_connectivity_issues_log TEXT;
ALTER TABLE employees ADD COLUMN preferred_development_tools TEXT;
ALTER TABLE employees ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employees ADD COLUMN mentorship_mentee_count INTEGER;
ALTER TABLE employees ADD COLUMN external_training_hours_total INTEGER;
ALTER TABLE employees ADD COLUMN internal_blog_posts_count INTEGER;
ALTER TABLE employees ADD COLUMN patent_applications_submitted INTEGER;
ALTER TABLE employees ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE employees ADD COLUMN travel_authorization_status BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_country_of_issue VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_visa_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_masked VARCHAR(11)