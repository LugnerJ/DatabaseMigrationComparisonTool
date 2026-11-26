DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS employee_profiles;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    bio TEXT,
    skills TEXT[],
    years_experience INT,
    emergency_contact VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    profile_id INT UNIQUE REFERENCES employee_profiles(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE,
    location VARCHAR(200),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(250),
    description TEXT,
    manager_id INT REFERENCES employees(id),
    deadline DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT
);

INSERT INTO employee_profiles (bio, skills, years_experience) VALUES ('Senior dev', ARRAY['Java', 'SQL'], 10);
INSERT INTO employees (profile_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO departments (name, location, budget_allocation) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO projects (title, description, manager_id, status) VALUES ('Migration Project', 'System migration', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN has_security_badge BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN badge_issue_date DATE;
ALTER TABLE employees ADD COLUMN badge_expiry_date DATE;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(200);
ALTER TABLE employees ADD COLUMN policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN team_lead_id INT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_office_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_count INT;
ALTER TABLE employees ADD COLUMN vesting_start_date DATE;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN health_plan_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_plan_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_plan_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_withholding_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN children_count INT;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_authorization_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_expiry DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN height_cm INT;
ALTER TABLE employees ADD COLUMN weight_kg INT;
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN alma_mater VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN professional_memberships TEXT;
ALTER TABLE employees ADD COLUMN publications TEXT;
ALTER TABLE employees ADD COLUMN patents TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_intern BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN apprenticeship_end_date DATE;
ALTER TABLE employees ADD COLUMN legacy_employee_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN archival_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_logs_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN password_last_reset DATE;
ALTER TABLE employees ADD COLUMN sso_provider VARCHAR(50)