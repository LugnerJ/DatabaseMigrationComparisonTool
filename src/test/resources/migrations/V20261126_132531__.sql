DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    internal_code VARCHAR(50),
    department_id INTEGER
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    manager_id INTEGER
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    skills VARCHAR(500),
    experience_years INTEGER,
    emergency_contact VARCHAR(255),
    home_address VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    deadline DATE,
    budget_allocated NUMERIC(15, 2),
    project_owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority INTEGER,
    due_time TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_phase VARCHAR(50),
    review_notes TEXT,
    flagged BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users, departments, employee_profiles, projects, project_tasks TO service_app;
GRANT SELECT ON users, departments, projects, project_tasks TO reporting_user;

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_emails TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_account_code VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(255);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_extension VARCHAR(20);

ALTER TABLE employee_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN performance_rating VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN current_manager_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN hire_date DATE;
ALTER TABLE employee_profiles ADD COLUMN termination_date DATE;
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN clearance_level VARCHAR(50);