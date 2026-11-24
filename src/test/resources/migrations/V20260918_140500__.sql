DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department_code VARCHAR(50),
    job_title VARCHAR(100),
    employee_level INTEGER DEFAULT 1,
    access_token_hash TEXT
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    profile_image_url TEXT,
    date_of_birth DATE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    preferences_theme VARCHAR(20) DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER,
    client_name VARCHAR(255),
    priority_rank INTEGER DEFAULT 0,
    tags VARCHAR(255),
    created_by_user_id INTEGER,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by_user_id) REFERENCES application_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INTEGER,
    performance_score INTEGER,
    comments TEXT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

INSERT INTO application_users (username, email, department_code, job_title) 
VALUES ('admin_primary', 'admin@enterprise.com', 'IT', 'Administrator');

INSERT INTO projects (project_name, description, budget, created_by_user_id)
VALUES ('Alpha Migration', 'Core database restructuring project', 50000.00, 1);

INSERT INTO user_profiles (user_id, bio, city, country_code)
VALUES (1, 'System administrator with 10 years experience.', 'Berlin', 'DE');

INSERT INTO project_members (project_id, user_id, role_name, weekly_hours_allocated)
VALUES (1, 1, 'Lead Architect', 40);

ALTER TABLE application_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS security_question_answer TEXT;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS audit_log_id INTEGER;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number VARCHAR(10);

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_links TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_updated_ip VARCHAR(45);

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assignment_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS departure_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_note TEXT;

INSERT INTO application_users (username, email, department_code) 
VALUES ('dev_user_01', 'dev01@company.com', 'ENG');

INSERT INTO application_users (username, email, department_code) 
VALUES ('dev_user_02', 'dev02@company.com', 'ENG');

UPDATE application_users SET is_active = TRUE WHERE username = 'admin_primary';
UPDATE projects SET budget = 55000.00 WHERE project_name = 'Alpha Migration';

-- Additional bulk inserts for dummy data consistency
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 12000.00);
INSERT INTO projects (project_name, budget) VALUES ('Gamma Project', 8500.00);
INSERT INTO projects (project_name, budget) VALUES ('Delta Project', 4500.00);
INSERT INTO projects (project_name, budget) VALUES ('Epsilon Project', 9900.00);

-- Final grant validation to ensure no access issues
GRANT USAGE ON SCHEMA public TO service_app_user;