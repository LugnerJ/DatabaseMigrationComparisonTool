DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS developer_role;
DROP USER IF EXISTS analyst_role;
DROP USER IF EXISTS manager_role;

CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    hired_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_rank INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_by INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT
);

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@org.com', 10);
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'North Wing');
INSERT INTO projects (project_name, start_date, priority_rank, status_code) VALUES ('Migration Alpha', '2023-01-01', 1, 'OPEN');

GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON department_staff TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN signature TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE users ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE users ADD COLUMN postal_code VARCHAR(10);
ALTER TABLE users ADD COLUMN country VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN status_update_date TIMESTAMP;
ALTER TABLE users ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE users ADD COLUMN project_count INTEGER;
ALTER TABLE users ADD COLUMN total_hours_logged INTEGER;
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE users ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE users ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE users ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE users ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE users ADD COLUMN badge_color VARCHAR(20);
ALTER TABLE users ADD COLUMN yearly_bonus_eligible BOOLEAN;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE users ADD COLUMN clearance_expiry DATE;
ALTER TABLE users ADD COLUMN background_check_date DATE;
ALTER TABLE users ADD COLUMN training_completed_status VARCHAR(20);
ALTER TABLE users ADD COLUMN mentor_assigned BOOLEAN;
ALTER TABLE users ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE users ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE users ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE users ADD COLUMN tax_file_number VARCHAR(20);
ALTER TABLE users ADD COLUMN payroll_bank_account VARCHAR(30);
ALTER TABLE users ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE users ADD COLUMN last_promotion_date DATE;
ALTER TABLE users ADD COLUMN tenure_years INTEGER;
ALTER TABLE users ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN sabbatical_balance INTEGER;
ALTER TABLE users ADD COLUMN vacation_accrual_rate NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN current_vacation_balance NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN sick_leave_balance NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN union_member BOOLEAN;
ALTER TABLE users ADD COLUMN union_local_id VARCHAR(10);
ALTER TABLE users ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE users ADD COLUMN disability_status BOOLEAN;
ALTER TABLE users ADD COLUMN gender_identity VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN eye_color VARCHAR(15);
ALTER TABLE users ADD COLUMN hair_color VARCHAR(15);
ALTER TABLE users ADD COLUMN height_cm INTEGER;
ALTER TABLE users ADD COLUMN weight_kg INTEGER;
ALTER TABLE users ADD COLUMN primary_skillset TEXT;
ALTER TABLE users ADD COLUMN secondary_skillset TEXT;
ALTER TABLE users ADD COLUMN tertiary_skillset TEXT;
ALTER TABLE users ADD COLUMN years_of_experience INTEGER;
ALTER TABLE users ADD COLUMN highest_degree VARCHAR(50);
ALTER TABLE users ADD COLUMN university_name VARCHAR(100);
ALTER TABLE users ADD COLUMN graduation_year INTEGER;
ALTER TABLE users ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE users ADD COLUMN visa_status VARCHAR(20);
ALTER TABLE users ADD COLUMN citizenship_country VARCHAR(50);
ALTER TABLE users ADD COLUMN residency_status VARCHAR(20);
ALTER TABLE users ADD COLUMN native_language VARCHAR(50);
ALTER TABLE users ADD COLUMN spoken_languages TEXT;
ALTER TABLE users ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE users ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE users ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE users ADD COLUMN pet_name VARCHAR(50);
ALTER TABLE users ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE users ADD COLUMN favorite_food VARCHAR(50);
ALTER TABLE users ADD COLUMN hobby_1 VARCHAR(50);
ALTER TABLE users ADD COLUMN hobby_2 VARCHAR(50);
ALTER TABLE users ADD COLUMN personal_motto TEXT;
ALTER TABLE users ADD COLUMN commute_method VARCHAR(20);
ALTER TABLE users ADD COLUMN commute_distance_km NUMERIC(5, 1);
ALTER TABLE users ADD COLUMN car_plate_number VARCHAR(15);
ALTER TABLE users ADD COLUMN public_transit_id VARCHAR(50);
ALTER TABLE users ADD COLUMN work_station_number VARCHAR(10);
ALTER TABLE users ADD COLUMN hardware_preferences TEXT;
ALTER TABLE users ADD COLUMN software_licenses_needed TEXT;
ALTER TABLE users ADD COLUMN jira_username VARCHAR(50);
ALTER TABLE users ADD COLUMN github_username VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users ADD COLUMN zoom_email VARCHAR(255);
ALTER TABLE users ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE users ADD COLUMN vpn_profile_name VARCHAR(50);
ALTER TABLE users ADD COLUMN network_access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN primary_server_id VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_server_id VARCHAR(20);
ALTER TABLE users ADD COLUMN backup_storage_quota_gb INTEGER;
ALTER TABLE users ADD COLUMN primary_project_role VARCHAR(50);
ALTER TABLE users ADD COLUMN backup_project_role VARCHAR(50);
ALTER TABLE users ADD COLUMN team_lead_id INTEGER;
ALTER TABLE users ADD COLUMN department_head_id INTEGER;