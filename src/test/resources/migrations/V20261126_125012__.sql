DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS junior_dev;
DROP ROLE IF EXISTS senior_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) DEFAULT 'iAmAHighlySecure!Password!1',
    role VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE,
    salary_grade INTEGER,
    is_remote BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    difficulty_score INTEGER,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    notes VARCHAR(5000)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content VARCHAR(4000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    effective_from DATE,
    effective_to DATE,
    status_code INTEGER,
    reviewer_id INTEGER REFERENCES users(id)
);

CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE senior_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO junior_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO senior_manager;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO senior_manager;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(1000);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE users ADD COLUMN employee_id_string VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE users ADD COLUMN access_token_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE task_comments ADD COLUMN hidden_by_moderator BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN priority_override INTEGER;
ALTER TABLE users ADD COLUMN notification_preferences VARCHAR(500);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN skills_list VARCHAR(2000);
ALTER TABLE task_comments ADD COLUMN edit_history VARCHAR(4000);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5,2);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN quoted_text VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN project_manager_comments VARCHAR(2000);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN steering_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN platform_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN linked_document_id VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_finalized BOOLEAN DEFAULT FALSE;