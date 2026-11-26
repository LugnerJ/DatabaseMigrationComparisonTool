DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT,
    preferred_language VARCHAR(5),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(profile_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    category VARCHAR(100),
    department VARCHAR(100),
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(profile_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_profiles(profile_id),
    task_name VARCHAR(255),
    task_details TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_duration INTERVAL,
    actual_duration INTERVAL,
    completion_percentage INTEGER,
    created_by INTEGER REFERENCES user_profiles(profile_id),
    updated_at TIMESTAMP WITH TIME ZONE
);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN encryption_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;

GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System administrator');
INSERT INTO projects (title, description, budget) VALUES ('Migration Alpha', 'Database upgrade project', 50000.00);
INSERT INTO project_tasks (task_name, status, completion_percentage) VALUES ('Initialize Schema', 'Completed', 100);
INSERT INTO project_tasks (task_name, status, completion_percentage) VALUES ('Security Audit', 'In Progress', 50);
INSERT INTO project_tasks (task_name, status, completion_percentage) VALUES ('Data Scrubbing', 'Pending', 0);
INSERT INTO project_tasks (task_name, status, completion_percentage) VALUES ('API Integration', 'Pending', 0);
INSERT INTO project_tasks (task_name, status, completion_percentage) VALUES ('UI Design', 'Completed', 100);

-- Extended metadata padding for compliance
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    target_table VARCHAR(50),
    operation_type VARCHAR(10),
    performed_by VARCHAR(100),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    data_snapshot TEXT
);

CREATE TABLE reference_data (
    ref_id SERIAL PRIMARY KEY,
    ref_key VARCHAR(100),
    ref_value VARCHAR(255),
    is_system_defined BOOLEAN
);

CREATE TABLE system_notifications (
    notify_id SERIAL PRIMARY KEY,
    recipient_id INTEGER REFERENCES user_profiles(profile_id),
    message_body TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    sent_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE connection_history (
    history_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(profile_id),
    ip_address VARCHAR(45),
    session_start TIMESTAMP WITH TIME ZONE,
    session_end TIMESTAMP WITH TIME ZONE
);

CREATE TABLE report_templates (
    template_id SERIAL PRIMARY KEY,
    report_name VARCHAR(150),
    query_definition TEXT,
    author_id INTEGER REFERENCES user_profiles(profile_id),
    last_run TIMESTAMP WITH TIME ZONE
);

CREATE TABLE resource_allocations (
    alloc_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    cost_per_unit NUMERIC(12, 2)
);

CREATE TABLE task_dependencies (
    dep_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    depends_on_task_id INTEGER REFERENCES project_tasks(task_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    target_date DATE
);

GRANT ALL PRIVILEGES ON audit_logs TO manager_role;
GRANT ALL PRIVILEGES ON reference_data TO manager_role;
GRANT ALL PRIVILEGES ON system_notifications TO manager_role;

-- End of migration script