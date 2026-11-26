DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS data_manager_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES project_members(member_id),
    task_name VARCHAR(255),
    assigned_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(20)
);

CREATE ROLE analyst_role;
CREATE ROLE editor_role;

CREATE USER data_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_role;
GRANT editor_role TO data_manager_user;

INSERT INTO users_system (username, email) VALUES ('admin_root', 'admin@example.com');
INSERT INTO projects (title, description, budget) VALUES ('Migration Project', 'Database schema migration', 50000.00);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_status INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_modified_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN city VARCHAR(100);
ALTER TABLE users_system ADD COLUMN country_code VARCHAR(3);
ALTER TABLE users_system ADD COLUMN preferences_json TEXT;
ALTER TABLE users_system ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users_system ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN password_expiry_date DATE;
ALTER TABLE users_system ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN security_question_hash VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags_list TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN file_reference_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sync_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN record_lock_id UUID;

ALTER TABLE project_assignments ADD COLUMN effort_units INTEGER;
ALTER TABLE project_assignments ADD COLUMN evaluation_score DECIMAL(5,2);
ALTER TABLE project_assignments ADD COLUMN comment_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN work_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_assignments ADD COLUMN client_id_reference INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN escalation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN log_entry_id BIGINT;

ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN manager_ref_id INTEGER;
ALTER TABLE project_members ADD COLUMN certification_id INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN active_project_count INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE project_members ADD COLUMN local_office_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;