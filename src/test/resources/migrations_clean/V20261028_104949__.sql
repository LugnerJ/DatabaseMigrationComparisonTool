DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_user;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    internal_code VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    department VARCHAR(100),
    manager_id INTEGER,
    office_location VARCHAR(100),
    preferred_language VARCHAR(10),
    timezone VARCHAR(100),
    employment_date DATE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES system_users(user_id),
    priority INTEGER,
    client_name VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    created_by INTEGER REFERENCES system_users(user_id),
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    reply_to_id INTEGER,
    attachment_ref VARCHAR(255),
    visibility_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER,
    notes TEXT
);

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE system_users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN social_security_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER;

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_contact VARCHAR(255);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_svc;
GRANT SELECT ON TABLE system_users TO reporting_user;
GRANT SELECT ON TABLE user_profiles TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@corp.internal');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project Alpha', 500000.00);
INSERT INTO project_tasks (task_title, status) VALUES ('Initial Cleanup', 'PENDING');
INSERT INTO task_comments (comment_text) VALUES ('Starting the infrastructure provisioning.');
INSERT INTO project_assignments (role_name) VALUES ('Project Manager');
INSERT INTO user_profiles (bio) VALUES ('Lead Database Architect');