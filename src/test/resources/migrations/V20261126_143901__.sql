DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS readonly_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;

CREATE ROLE readonly_role;
CREATE ROLE editor_role;
CREATE ROLE analyst_role;

CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT readonly_role TO editor_role;
GRANT editor_role TO analyst_role;
GRANT readonly_role TO editor_user;
GRANT editor_role TO editor_user;
GRANT analyst_role TO analyst_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    department VARCHAR(50),
    employment_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20),
    task_type VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users_system(user_id)
);

GRANT SELECT ON users_system TO readonly_role;
GRANT SELECT ON projects TO readonly_role;
GRANT SELECT ON project_members TO readonly_role;
GRANT SELECT ON project_tasks TO readonly_role;

GRANT INSERT, UPDATE, DELETE ON projects TO editor_role;
GRANT INSERT, UPDATE, DELETE ON project_members TO editor_role;
GRANT INSERT, UPDATE, DELETE ON project_tasks TO editor_role;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;

INSERT INTO users_system (username, email, department, employment_type) VALUES ('admin', 'admin@corp.com', 'IT', 'Full-Time');
INSERT INTO users_system (username, email, department, employment_type) VALUES ('dev1', 'dev1@corp.com', 'Engineering', 'Full-Time');
INSERT INTO users_system (username, email, department, employment_type) VALUES ('pm1', 'pm1@corp.com', 'Management', 'Full-Time');

INSERT INTO projects (name, description, start_date, budget, priority, status, manager_id) VALUES ('Core Migration', 'Database Migration Project', '2024-01-01', 50000.00, 1, 'active', 3);
INSERT INTO projects (name, description, start_date, budget, priority, status, manager_id) VALUES ('UI Overhaul', 'Frontend Refresh', '2024-03-01', 25000.00, 2, 'planned', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, details, severity, task_type) VALUES (1, 2, 'Setup Schema', 'Define table structures', 'high', 'dev');
INSERT INTO project_tasks (project_id, assigned_to, title, details, severity, task_type) VALUES (1, 2, 'Migrate Data', 'Move data to new instances', 'critical', 'dev');
INSERT INTO project_tasks (project_id, assigned_to, title, details, severity, task_type) VALUES (2, 2, 'Design Mockups', 'Create UI components', 'medium', 'design');

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN access_level INTEGER;
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_members ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN exit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN outsourced_vendor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN work_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN calendar_event_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN next_run_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cache_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN debug_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feature_flag_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN translation_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN display_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN style_theme VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN custom_metadata TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN history_log_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN source_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN integration_batch_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN processing_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN queue_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_processed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN shared_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN public_access_granted BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN view_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_viewed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN desk_location VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN printer_access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN fleet_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN training_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN license_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN contract_signed_date DATE;
ALTER TABLE project_tasks ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bank_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN branch_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN account_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN routing_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_tasks ADD COLUMN bonus_tier INTEGER;
ALTER TABLE project_tasks ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE project_tasks ADD COLUMN benefits_plan_id VARCHAR(50)