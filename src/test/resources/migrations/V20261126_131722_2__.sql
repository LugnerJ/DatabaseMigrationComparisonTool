DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255)
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    role_name VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES user_profiles(id),
    budget_allocated NUMERIC(15, 2),
    priority INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assignee_id INT REFERENCES user_profiles(id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    description TEXT,
    task_type VARCHAR(50),
    complexity_level INT,
    tags TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT developer_role TO junior_dev;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Design', 'DSG', 'Building B');
INSERT INTO user_profiles (username, email, role_name) VALUES ('admin_user', 'admin@example.com', 'Admin');
INSERT INTO projects (title, status, priority) VALUES ('Migration Project', 'Active', 1);

ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address TEXT;
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE user_profiles ADD COLUMN language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN signature TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN security_question TEXT;
ALTER TABLE user_profiles ADD COLUMN security_answer TEXT;
ALTER TABLE user_profiles ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN oauth_id VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN stripe_customer_id VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN subscription_plan VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linkedin_profile TEXT;
ALTER TABLE user_profiles ADD COLUMN website_url TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN discord_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN telegram_username VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN termination_date DATE;
ALTER TABLE user_profiles ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN manager_id INT;
ALTER TABLE user_profiles ADD COLUMN office_desk_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN access_level INT;
ALTER TABLE user_profiles ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN allergies TEXT;
ALTER TABLE user_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE user_profiles ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN pant_size VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN nickname VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN suffix VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN maiden_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN number_of_children INT;
ALTER TABLE user_profiles ADD COLUMN military_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN veteran_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN ethnic_origin VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN religion VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN political_affiliation VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN blood_donor_eligible BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN organ_donor BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN vision_correction BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN smoker BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN alcohol_consumer BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN exercise_frequency VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN sleep_hours_average INT;
ALTER TABLE user_profiles ADD COLUMN commute_method VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN commute_time_minutes INT;
ALTER TABLE user_profiles ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN driver_license_state VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN passport_country VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN work_permit_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_security_number VARCHAR(20)