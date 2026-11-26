DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(100),
    department VARCHAR(100),
    office_location VARCHAR(100),
    preferred_language VARCHAR(10),
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INT DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    priority_level INT,
    manager_id INT REFERENCES users(user_id),
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    region VARCHAR(50),
    category VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_user_id INT REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    task_notes TEXT,
    priority VARCHAR(20),
    milestone_name VARCHAR(100),
    dependency_task_id INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_assignment VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT,
    weekly_capacity INT,
    reporting_to_id INT REFERENCES users(user_id),
    special_instructions TEXT
);
INSERT INTO users (username, email, role_name, department) VALUES ('admin_user', 'admin@corp.com', 'Administrator', 'IT');
INSERT INTO users (username, email, role_name, department) VALUES ('dev_one', 'dev1@corp.com', 'Developer', 'Engineering');
INSERT INTO projects (project_name, project_code, budget, status) VALUES ('Migration Alpha', 'MIG-001', 50000.00, 'Active');
INSERT INTO projects (project_name, project_code, budget, status) VALUES ('Database Beta', 'DB-002', 75000.00, 'Planning');
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN gender VARCHAR(20);
ALTER TABLE users ADD COLUMN salary_grade INT;
ALTER TABLE users ADD COLUMN years_of_experience INT;
ALTER TABLE users ADD COLUMN highest_degree VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE projects ADD COLUMN technical_debt_index INT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_review_url TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_level INT;
ALTER TABLE project_tasks ADD COLUMN tester_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_available INT;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_mentor_id INT;
ALTER TABLE project_members ADD COLUMN performance_score NUMERIC(5, 2)