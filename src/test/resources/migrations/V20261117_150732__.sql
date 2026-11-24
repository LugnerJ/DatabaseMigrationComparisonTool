DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_guest;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active_status BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    cost_center_code VARCHAR(50),
    head_of_department VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocated INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    priority_rating INTEGER,
    deadline_timestamp TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_content TEXT,
    posted_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;

GRANT SELECT ON system_users TO app_user_guest;
GRANT SELECT ON user_profiles TO app_user_guest;
GRANT SELECT ON company_departments TO app_user_guest;
GRANT SELECT ON projects TO app_user_guest;
GRANT SELECT ON project_members TO app_user_guest;
GRANT SELECT ON project_tasks TO app_user_guest;
GRANT SELECT ON task_comments TO app_user_guest;
GRANT SELECT ON project_assignments TO app_user_guest;

INSERT INTO company_departments (dept_name, cost_center_code, head_of_department) VALUES ('Engineering', 'ENG-001', 'Alice Smith');
INSERT INTO company_departments (dept_name, cost_center_code, head_of_department) VALUES ('Marketing', 'MKT-002', 'Bob Jones');
INSERT INTO company_departments (dept_name, cost_center_code, head_of_department) VALUES ('Human Resources', 'HR-003', 'Charlie Brown');

INSERT INTO system_users (username, email_address, access_level) VALUES ('admin_user', 'admin@company.com', 99);
INSERT INTO system_users (username, email_address, access_level) VALUES ('standard_user', 'user@company.com', 1);

INSERT INTO projects (project_title, dept_id, start_date, budget_allocated) VALUES ('Database Migration', 1, '2023-10-01', 50000);
INSERT INTO projects (project_title, dept_id, start_date, budget_allocated) VALUES ('Summer Campaign', 2, '2023-11-01', 25000);

ALTER TABLE system_users ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE system_users ADD COLUMN authentication_token VARCHAR(256);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN role_notes TEXT;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN description_text TEXT;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN edited_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN budget_year INTEGER;
ALTER TABLE company_departments ADD COLUMN iso_standard_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN location_site VARCHAR(100)