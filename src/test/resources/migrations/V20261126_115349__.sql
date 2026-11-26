DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    phone_number VARCHAR(50),
    department VARCHAR(100),
    job_title VARCHAR(100),
    timezone VARCHAR(100) DEFAULT 'UTC',
    language_code VARCHAR(10) DEFAULT 'en',
    theme_preference VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    account_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INT DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INT REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority VARCHAR(50),
    is_template BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    archive_date TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(255),
    client_contact_email VARCHAR(255),
    tags TEXT[]
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    color_code VARCHAR(10),
    sort_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    category_id INT REFERENCES project_categories(id),
    assigned_to INT REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    priority INT DEFAULT 1,
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INT DEFAULT 1
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_categories TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;

GRANT SELECT ON TABLE users TO project_viewer;
GRANT SELECT ON TABLE projects TO project_viewer;
GRANT SELECT ON TABLE project_categories TO project_viewer;
GRANT SELECT ON TABLE project_tasks TO project_viewer;
GRANT SELECT ON TABLE project_members TO project_viewer;

INSERT INTO users (username, email, full_name, bio, department, job_title) VALUES ('admin_user', 'admin@example.com', 'Admin User', 'System Administrator', 'IT', 'Manager');
INSERT INTO projects (name, description, owner_id, status, priority) VALUES ('Alpha Project', 'Initial Development Phase', 1, 'active', 'high');
INSERT INTO project_categories (project_id, name, description, color_code) VALUES (1, 'Development', 'Software coding tasks', '#FF5733');
INSERT INTO project_tasks (project_id, category_id, title, description, priority, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 'Design and implement the migration scripts', 5, 20);
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (1, 1, 'Owner', 10);

ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN subtask_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN last_activity_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;
ALTER TABLE projects ADD COLUMN risk_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_members ADD COLUMN capacity_percentage INT DEFAULT 100;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN temporary_access_until TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_user_id INT REFERENCES users(id);
ALTER TABLE project_members ADD COLUMN emergency_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE users ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN key_results TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN mentor_id INT;
ALTER TABLE project_members ADD COLUMN project_clearance_level INT;
ALTER TABLE users ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated_per_week INT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE users ADD COLUMN subscription_level VARCHAR(50);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_pipeline_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment_configuration TEXT;
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN authentication_method VARCHAR(50)