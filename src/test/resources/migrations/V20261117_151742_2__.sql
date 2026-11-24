DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_code VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone_offset INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES application_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    profile_picture_url VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE,
    birth_date DATE,
    department VARCHAR(50),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    status VARCHAR(20),
    priority_level INTEGER,
    created_by INTEGER REFERENCES application_users(user_id),
    updated_at TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_name VARCHAR(30),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES application_users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(10)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    mentions_user_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP,
    deadline_extension_days INTEGER,
    notes TEXT,
    is_archived BOOLEAN DEFAULT FALSE,
    last_reviewed_by INTEGER REFERENCES application_users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_name, budget_limit, status) VALUES ('Migration Project', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget_limit, status) VALUES ('Security Audit', 25000.00, 'PLANNED');
INSERT INTO projects (project_name, budget_limit, status) VALUES ('Cloud Infrastructure', 120000.00, 'ACTIVE');
INSERT INTO projects (project_name, budget_limit, status) VALUES ('UI Overhaul', 15000.00, 'HOLD');
INSERT INTO projects (project_name, budget_limit, status) VALUES ('Data Cleanup', 5000.00, 'COMPLETED');

ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN address_line1 VARCHAR(150);
ALTER TABLE application_users ADD COLUMN address_line2 VARCHAR(150);
ALTER TABLE application_users ADD COLUMN city VARCHAR(50);
ALTER TABLE application_users ADD COLUMN state VARCHAR(50);
ALTER TABLE application_users ADD COLUMN postal_code VARCHAR(10);
ALTER TABLE application_users ADD COLUMN country VARCHAR(50);
ALTER TABLE application_users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE application_users ADD COLUMN hire_date DATE;
ALTER TABLE application_users ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE application_users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE application_users ADD COLUMN salary_grade INTEGER;
ALTER TABLE application_users ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE application_users ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE application_users ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE application_users ADD COLUMN skill_set TEXT;
ALTER TABLE application_users ADD COLUMN certifications TEXT;
ALTER TABLE application_users ADD COLUMN clearance_level INTEGER;
ALTER TABLE application_users ADD COLUMN probation_end_date DATE;
ALTER TABLE application_users ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE application_users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE application_users ADD COLUMN floor_number INTEGER;
ALTER TABLE application_users ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE application_users ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE application_users ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE application_users ADD COLUMN policy_number VARCHAR(50);
ALTER TABLE application_users ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE application_users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE application_users ADD COLUMN allergies TEXT;
ALTER TABLE application_users ADD COLUMN emergency_info_notes TEXT;
ALTER TABLE application_users ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE application_users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE application_users ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE application_users ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE application_users ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE application_users ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE application_users ADD COLUMN gender VARCHAR(10);
ALTER TABLE application_users ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE application_users ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE application_users ADD COLUMN disability_status BOOLEAN;
ALTER TABLE application_users ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE application_users ADD COLUMN work_permit_expiry DATE;
ALTER TABLE application_users ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE application_users ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE application_users ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN last_performance_review DATE;