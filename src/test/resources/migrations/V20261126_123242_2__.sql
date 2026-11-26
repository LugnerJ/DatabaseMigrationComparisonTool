DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS resource_allocations;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS access_records;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(255) NOT NULL,
    setting_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    active_status BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(150) NOT NULL,
    description TEXT,
    lead_user_id INTEGER REFERENCES user_profiles(user_id),
    established_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(team_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    start_date TIMESTAMP WITH TIME ZONE,
    end_date TIMESTAMP WITH TIME ZONE,
    completion_percentage NUMERIC(5, 2) DEFAULT 0.00,
    tags TEXT[]
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(50),
    message TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(100),
    entity_id INTEGER,
    action_performed VARCHAR(100),
    performed_by_id INTEGER REFERENCES user_profiles(user_id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    parent_category_id INTEGER REFERENCES category_metadata(category_id),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE resource_allocations (
    allocation_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    hours_allocated NUMERIC(10, 2),
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    dependent_on_task_id INTEGER REFERENCES project_tasks(task_id),
    dependency_type VARCHAR(50)
);

CREATE TABLE work_logs (
    work_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    duration_minutes INTEGER,
    summary TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_records (
    record_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    ip_address VARCHAR(45),
    access_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_success BOOLEAN
);

ALTER TABLE user_profiles ADD COLUMN internal_code UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_teams ADD COLUMN region_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN verified_by_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE application_settings ADD COLUMN environment_scope VARCHAR(50);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;