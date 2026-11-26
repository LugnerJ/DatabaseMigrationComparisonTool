DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_auth(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO users_auth (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_id, project_name, description, budget) VALUES (1, 'System Migration', 'Database migration project', 50000.00);
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Initial schema setup');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Data validation');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Performance tuning');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'User mapping');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Security audit');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Documentation');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Integration testing');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Deployment');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Backup routines');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Final cleanup');

INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 1 Complete');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 2 Complete');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 3 Complete');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 4 Complete');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 5 Complete');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Validation pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Ready for tuning');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Mapping in progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 1, 'Audit log created');

ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE users_auth ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_milestones ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN category_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE users_auth ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN start_fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN impact_area VARCHAR(50);
ALTER TABLE projects ADD COLUMN end_fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN author_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN dev_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN roadmap_url TEXT;
ALTER TABLE tasks ADD COLUMN requirements_doc_url TEXT;
ALTER TABLE tasks ADD COLUMN design_doc_url TEXT;
ALTER TABLE tasks ADD COLUMN jira_link TEXT;
ALTER TABLE tasks ADD COLUMN confluence_link TEXT;
ALTER TABLE tasks ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_slack_channel VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN mitigation_plan TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_days NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN actual_effort_days NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN annual_revenue_impact NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE projects ADD COLUMN exit_criteria TEXT;
ALTER TABLE projects ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN verification_step TEXT;
ALTER TABLE tasks ADD COLUMN validation_step TEXT;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE users_auth ADD COLUMN access_scope TEXT;
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN software_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_project BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_project BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN manager_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN approved_by_id INTEGER;
ALTER TABLE tasks ADD COLUMN test_suite_url TEXT;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE tasks ADD COLUMN monitoring_alerts_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN logs_retention_days INTEGER;