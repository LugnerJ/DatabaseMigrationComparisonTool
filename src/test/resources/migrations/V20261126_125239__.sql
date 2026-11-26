DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    dept_id INT NOT NULL REFERENCES departments(dept_id),
    role_title VARCHAR(50),
    hired_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INT,
    due_date TIMESTAMP
);

CREATE TABLE task_metadata (
    meta_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES tasks(task_id),
    category VARCHAR(50),
    tags TEXT[],
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES tasks(task_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2);
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS version_number INT DEFAULT 1;
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS salary_grade INT;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS reports_to_id INT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS parent_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_role VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_dept_id INT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS audit_user_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS complexity_score INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective_statement TEXT;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS employment_type VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS probation_end_date DATE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS profile_image_path VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS moderation_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percent INT DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS password_hash VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS workflow_state VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS custom_attributes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS shift_pattern VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS office_desk_number VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS certification_list TEXT[];
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS office_phone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS deleted_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS custom_field_data TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS performance_rating INT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN IF NOT EXISTS registration_source VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(100);
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS last_viewed_by_id INT;
ALTER TABLE task_metadata ADD COLUMN IF NOT EXISTS retention_policy_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS primary_stakeholder_id INT;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS skill_set TEXT[];
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS tax_id_masked VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_phone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS flagged_by_user_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS vacation_end_date DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fax_number VARCHAR(20)