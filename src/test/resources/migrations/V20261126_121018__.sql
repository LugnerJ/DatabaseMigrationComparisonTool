DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS workflow_states;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS access_control_lists;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    parent_dept_id INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) UNIQUE NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_id INTEGER REFERENCES user_roles(role_id),
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(150) NOT NULL,
    lead_id INTEGER REFERENCES user_profiles(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority_rank INTEGER DEFAULT 0,
    deadline DATE,
    team_id INTEGER REFERENCES project_teams(team_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_summary VARCHAR(1000),
    estimated_hours INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_user_id INTEGER,
    action_performed VARCHAR(255),
    affected_table VARCHAR(100)
);
CREATE TABLE workflow_states (
    state_id SERIAL PRIMARY KEY,
    state_label VARCHAR(50) NOT NULL,
    is_terminal BOOLEAN DEFAULT FALSE
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_by INTEGER REFERENCES user_profiles(user_id),
    update_ts TIMESTAMP WITH TIME ZONE
);
CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    target_resource VARCHAR(255),
    permission_mask INTEGER,
    assigned_role_id INTEGER REFERENCES user_roles(role_id)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON audit_logs TO analyst_user;
GRANT SELECT ON department_hierarchy TO analyst_user;
GRANT SELECT ON workflow_states TO analyst_user;
INSERT INTO user_roles (role_name, access_level) VALUES ('Administrator', 10), ('Editor', 5), ('Viewer', 1);
INSERT INTO department_hierarchy (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 500000.00), (2, 'Operations', 250000.00);
INSERT INTO workflow_states (state_label, is_terminal) VALUES ('Draft', FALSE), ('In Progress', FALSE), ('Completed', TRUE), ('Archived', TRUE);
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_RETRIES', '5'), ('TIMEOUT_MS', '30000'), ('ENV', 'PRODUCTION');
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status_id INTEGER REFERENCES workflow_states(state_id);
ALTER TABLE project_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE department_hierarchy ADD COLUMN location_code VARCHAR(10);
ALTER TABLE user_roles ADD COLUMN permissions_json TEXT;
ALTER TABLE project_teams ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE access_control_lists ADD COLUMN audit_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE workflow_states ADD COLUMN next_state_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_teams ADD COLUMN parent_team_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_origin VARCHAR(255);
ALTER TABLE user_roles ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN manager_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE system_configurations ADD COLUMN is_readonly BOOLEAN DEFAULT FALSE;
ALTER TABLE access_control_lists ADD COLUMN expiration_ts TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN profile_summary TEXT;
ALTER TABLE project_metadata ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_teams ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE workflow_states ADD COLUMN transition_rules TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE user_roles ADD COLUMN auto_approve BOOLEAN DEFAULT FALSE;
ALTER TABLE department_hierarchy ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE system_configurations ADD COLUMN cached_version INTEGER;
ALTER TABLE access_control_lists ADD COLUMN scope_group_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN tags_list TEXT;
ALTER TABLE project_teams ADD COLUMN mission_statement TEXT;
ALTER TABLE workflow_states ADD COLUMN color_hex VARCHAR(7);
ALTER TABLE audit_logs ADD COLUMN performance_metric FLOAT;
ALTER TABLE user_roles ADD COLUMN inheritance_role_id INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN allowed_ip_range VARCHAR(100);
ALTER TABLE access_control_lists ADD COLUMN inherited_from_id INTEGER;