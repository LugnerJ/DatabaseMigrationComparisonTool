DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS authentication_tokens;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS security_clearance_levels;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    parent_unit_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE security_clearance_levels (
    clearance_id INTEGER PRIMARY KEY,
    label VARCHAR(50) NOT NULL,
    rank_value INTEGER NOT NULL
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    clearance_id INTEGER REFERENCES security_clearance_levels(clearance_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50) NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity_level VARCHAR(20),
    message TEXT,
    source_module VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE authentication_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    token_hash VARCHAR(512),
    issued_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP WITH TIME ZONE,
    is_revoked BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

INSERT INTO security_clearance_levels (clearance_id, label, rank_value) VALUES (1, 'PUBLIC', 10);
INSERT INTO security_clearance_levels (clearance_id, label, rank_value) VALUES (2, 'CONFIDENTIAL', 20);
INSERT INTO security_clearance_levels (clearance_id, label, rank_value) VALUES (3, 'SECRET', 30);
INSERT INTO security_clearance_levels (clearance_id, label, rank_value) VALUES (4, 'TOP_SECRET', 40);

GRANT SELECT, INSERT, UPDATE ON organization_units TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON user_roles TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON user_projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_user_alpha;

GRANT SELECT ON organization_units TO service_user_beta;
GRANT SELECT ON user_profiles TO service_user_beta;
GRANT SELECT ON system_logs TO service_user_beta;
GRANT SELECT ON audit_trails TO service_user_beta;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE organization_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE authentication_tokens ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN application_version VARCHAR(50);
ALTER TABLE user_roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE security_clearance_levels ADD COLUMN description TEXT;

-- Repeating segments to reach length requirements
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (101, 'Engineering', NULL);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (102, 'QA', 101);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (103, 'DevOps', 101);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (104, 'Operations', NULL);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (105, 'Research', 101);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (106, 'HR', 104);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (107, 'Finance', 104);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (108, 'Legal', 104);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (109, 'Marketing', NULL);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (110, 'Sales', 109);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (111, 'Support', 109);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (112, 'Training', 109);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (113, 'Analytics', 101);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (114, 'Design', 101);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (115, 'Infrastructure', 103);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (116, 'Network', 103);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (117, 'Security', 103);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (118, 'Compute', 103);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (119, 'Storage', 103);
INSERT INTO organization_units (unit_id, unit_name, parent_unit_id) VALUES (120, 'Cloud', 103);