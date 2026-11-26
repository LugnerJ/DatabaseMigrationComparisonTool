DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    status TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP WITH TIME ZONE
);
INSERT INTO users (username, email, preferences) VALUES ('admin_user', 'admin@company.com', '{"theme": "dark"}');
INSERT INTO projects (name, budget, start_date, owner_id) VALUES ('Migration Project', 50000.00, '2023-10-01', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Initial Setup', 'Initialize DB', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Write Queries', 'Create complex SQL', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Run Tests', 'Verify execution', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Deployment', 'Final check', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Optimization', 'Performance tuning', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Security Audit', 'Review privileges', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Cleanup', 'Remove temporary data', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Backups', 'Schedule daily jobs', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Logging', 'Setup monitoring', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Documentation', 'Update Wiki', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Dependency Update', 'Upgrade dependencies', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Cache Config', 'Improve performance', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'API Integration', 'Link external systems', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Frontend Fix', 'UI improvements', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'CSS Refactor', 'Clean styles', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Database Indexing', 'Create indexes', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Error Handling', 'Improve logs', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Testing phase', 'Integration tests', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Deployment Prep', 'Env variables', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'CI/CD Pipeline', 'Jenkins setup', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Health Checks', 'Write probes', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Performance Test', 'Load tests', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Bug Triage', 'Clean tickets', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Capacity Planning', 'Forecast traffic', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Internal Review', 'Peer feedback', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Final Approval', 'Stakeholder signoff', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Handover', 'Knowledge transfer', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Closing Meeting', 'Wrap up', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Feedback Analysis', 'Learn lessons', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'System Cleanup', 'Archive project', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Post-mortem', 'Write report', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Celebrate', 'Team lunch', 1, 'Pending', 1);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity INTEGER;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN environment TEXT;
ALTER TABLE project_tasks ADD COLUMN severity TEXT;
ALTER TABLE project_tasks ADD COLUMN impact TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verifier_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN metadata_info TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN office_location TEXT;
ALTER TABLE project_tasks ADD COLUMN timezone TEXT;
ALTER TABLE project_tasks ADD COLUMN visibility_scope TEXT;
ALTER TABLE project_tasks ADD COLUMN encryption_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN data_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN requestor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN source_system TEXT;
ALTER TABLE project_tasks ADD COLUMN error_code TEXT;
ALTER TABLE project_tasks ADD COLUMN stack_trace TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN manager_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN customer_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_name TEXT;
ALTER TABLE project_tasks ADD COLUMN release_version TEXT;
ALTER TABLE project_tasks ADD COLUMN feature_flag TEXT;
ALTER TABLE project_tasks ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN contract_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN SLA_status TEXT;
ALTER TABLE project_tasks ADD COLUMN support_level TEXT;
ALTER TABLE project_tasks ADD COLUMN alert_type TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_duration_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN total_cost_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN total_cost_actual NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN contingency_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN stakeholder_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_reference_id TEXT;
ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN purge_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN template_name TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN state_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN transition_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code TEXT;
ALTER TABLE project_tasks ADD COLUMN icon_name TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_field_data TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN rate_card_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN currency_code TEXT;
ALTER TABLE project_tasks ADD COLUMN tax_code TEXT;
ALTER TABLE project_tasks ADD COLUMN invoice_number TEXT;
ALTER TABLE project_tasks ADD COLUMN payment_status TEXT;
ALTER TABLE project_tasks ADD COLUMN fulfillment_status TEXT;
ALTER TABLE project_tasks ADD COLUMN shipping_tracking_number TEXT;
ALTER TABLE project_tasks ADD COLUMN delivery_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN cancellation_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN refund_amount NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN feedback_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN survey_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN interaction_channel TEXT;
ALTER TABLE project_tasks ADD COLUMN agent_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN satisfaction_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_method TEXT;
ALTER TABLE project_tasks ADD COLUMN script_name TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_status TEXT;
ALTER TABLE project_tasks ADD COLUMN test_result TEXT;
ALTER TABLE project_tasks ADD COLUMN coverage_percentage NUMERIC(5,2)