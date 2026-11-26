DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    office_location VARCHAR(100),
    employment_date DATE,
    salary_grade INT,
    emergency_contact VARCHAR(255),
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES users(user_id),
    priority INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20),
    category VARCHAR(100),
    client_name VARCHAR(255)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    created_by INT REFERENCES users(user_id),
    milestone_id INT,
    task_type VARCHAR(50),
    dependency_id INT,
    archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permissions_level INT,
    access_token VARCHAR(500),
    last_accessed TIMESTAMP,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT ON users TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON tasks TO report_generator;
GRANT SELECT ON project_members TO report_generator;

INSERT INTO users (username, email, department) VALUES ('admin', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 50000.00);
INSERT INTO tasks (title, assigned_to) VALUES ('Setup Database', 1);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN push_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN sms_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN;
ALTER TABLE users ADD COLUMN failed_login_attempts INT;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE users ADD COLUMN account_tier VARCHAR(50);
ALTER TABLE users ADD COLUMN audit_trail_id INT;
ALTER TABLE users ADD COLUMN temporary_access_end TIMESTAMP;

ALTER TABLE projects ADD COLUMN version_number INT;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN;
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN impact_analysis_report TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN team_size INT;
ALTER TABLE projects ADD COLUMN resource_allocation_percentage INT;
ALTER TABLE projects ADD COLUMN total_tasks_completed INT;
ALTER TABLE projects ADD COLUMN total_tasks_pending INT;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);

ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE tasks ADD COLUMN sequence_number INT;
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(2048);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE tasks ADD COLUMN label_tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN epic_id INT;
ALTER TABLE tasks ADD COLUMN feature_set_id INT;
ALTER TABLE tasks ADD COLUMN platform VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN logs_link VARCHAR(2048);
ALTER TABLE tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE tasks ADD COLUMN developer_owner_id INT;
ALTER TABLE tasks ADD COLUMN review_link VARCHAR(2048);
ALTER TABLE tasks ADD COLUMN approval_date TIMESTAMP;