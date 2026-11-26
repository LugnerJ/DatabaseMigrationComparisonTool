DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_role;
DROP ROLE IF EXISTS alice;
DROP ROLE IF EXISTS bob;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(255)
);

CREATE ROLE manager_role;
CREATE ROLE dev_role;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_role;

GRANT manager_role TO alice;
GRANT dev_role TO bob;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);

INSERT INTO projects (title, description, manager_id, status) VALUES ('Cloud Migration', 'Migrate servers to AWS', 1, 'in-progress');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Market Research', 'Analyze Q4 data', 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Set up VPC', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Migrate DB', 1, 3);

INSERT INTO logs (event_type, actor_name) VALUES ('USER_CREATED', 'admin');
INSERT INTO logs (event_type, actor_name) VALUES ('PROJECT_CREATED', 'alice');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_manager VARCHAR(255);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE logs ADD COLUMN application_version VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN employee_count INTEGER;
ALTER TABLE logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_role_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN reports_to INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE users ADD COLUMN linkedin_url TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE logs ADD COLUMN resource_uri TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE logs ADD COLUMN database_node_id INTEGER;
ALTER TABLE project_members ADD COLUMN probation_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE logs ADD COLUMN process_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN completion_verification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE logs ADD COLUMN query_execution_time_ms INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN work_location VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimation_method VARCHAR(20);
ALTER TABLE users ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE logs ADD COLUMN server_cluster_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN board_column_index INTEGER;
ALTER TABLE users ADD COLUMN account_locked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE logs ADD COLUMN log_priority INTEGER;
ALTER TABLE project_members ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE logs ADD COLUMN environment_name VARCHAR(20);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE logs ADD COLUMN request_latency_ms INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link TEXT;
ALTER TABLE users ADD COLUMN status_message TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE logs ADD COLUMN log_source VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_granted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE logs ADD COLUMN raw_data_payload TEXT;
ALTER TABLE project_members ADD COLUMN employee_id_external VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by_user_id INTEGER REFERENCES users(id);