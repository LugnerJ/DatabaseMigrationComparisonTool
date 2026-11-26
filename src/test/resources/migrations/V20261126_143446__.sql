DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_viewer;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(1024),
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    security_level INTEGER DEFAULT 1,
    failed_login_attempts INTEGER DEFAULT 0
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget INTEGER,
    manager_id INTEGER,
    established_date DATE,
    department_code VARCHAR(20) UNIQUE
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(255),
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    project_lead_id INTEGER REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date DATE,
    contribution_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(500),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    dependency_task_id INTEGER
);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO users (username, email) VALUES ('viewer_user', 'viewer@company.com');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE users RENAME COLUMN bio TO profile_summary;
ALTER TABLE project_tasks RENAME COLUMN task_name TO title;
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE department_staff ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN role_description VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN temporary_access_code VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN milestone_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN external_id VARCHAR(255);
ALTER TABLE users ADD COLUMN notification_preferences VARCHAR(500);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE users ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE users ADD COLUMN session_token VARCHAR(512);
ALTER TABLE users ADD COLUMN session_expiry TIMESTAMP;
ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_url VARCHAR(1024);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE users ADD COLUMN account_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_routing_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_entry_id VARCHAR(255);
ALTER TABLE users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN data_sharing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN approval_workflow_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN execution_priority VARCHAR(50)