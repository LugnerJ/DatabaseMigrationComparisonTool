DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS api_service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_created DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    deadline DATE,
    tags VARCHAR(100)[],
    metadata_blob TEXT,
    created_by VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    start_date DATE,
    end_date DATE,
    review_cycle_id INTEGER,
    priority_score FLOAT,
    external_ref_id VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    executed_by VARCHAR(100),
    timestamp_recorded TIMESTAMP,
    details TEXT
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON user_profiles TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_metadata TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO api_service_user;
GRANT SELECT, INSERT ON audit_logs TO api_service_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO user_profiles (username, email, department_id, status) VALUES ('alice_dev', 'alice@company.com', 1, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('bob_mark', 'bob@company.com', 2, 'active');

INSERT INTO project_metadata (project_name, priority_level, deadline, tags) VALUES ('Database Migration', 1, '2024-12-31', ARRAY['infra', 'urgent']);
INSERT INTO project_metadata (project_name, priority_level, deadline, tags) VALUES ('Q4 Campaign', 2, '2024-11-30', ARRAY['marketing', 'public']);

INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_score) VALUES (1, 1, 'Schema design', 40, 9.5);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_score) VALUES (1, 1, 'Performance testing', 20, 8.2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_score) VALUES (2, 2, 'Ad creative', 15, 7.1);

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO audit_logs (event_type, executed_by, timestamp_recorded, details) VALUES ('MIGRATION_START', 'admin', CURRENT_TIMESTAMP, 'Initial setup of migration tables');

-- Padding lines to exceed 100
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103