DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'draft',
    priority_score INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    assignee_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'todo'
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, security_level) VALUES ('admin_user', 'admin@system.local', 10);
INSERT INTO projects (name, description, budget, status) VALUES ('Initial Project', 'System initialization', 10000.00, 'active');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup Database', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Configure Security', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Backup', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Log Analysis', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cache Warmup', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Index Creation', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Vacuum Maintenance', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Migration', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Audit Logging', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Sync', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Connectivity Test', 1);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Testing', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Audit', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Report Generation', 7);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Integration', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment Prep', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Final Validation', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Post-Launch Cleanup', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Resource Allocation', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Team Training', 16);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Vendor Liaison', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Compliance Check', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Archival Routine', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Monitoring Setup', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Alert Configuration', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Metric Collection', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Dashboard Creation', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Validation', 9);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Sanity Check', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Hotfix Procedure', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Regression Test', 14);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Build Scripting', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Environment Sync', 7);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Code Review', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Unit Testing', 18);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Integration Test', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment Pipeline', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'State Management', 11);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Caching Logic', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Queue Management', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Worker Scaling', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Balancer', 7);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Reverse Proxy', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'TLS Certificate', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'DNS Management', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Firewall Policy', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Network Isolation', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'VPC Peering', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'IAM Role Setup', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Key Management', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Secret Rotation', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Session Store', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cookie Security', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Auth Token Logic', 7);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Scope Definition', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Requirement Doc', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Wireframe Design', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'UI Component Build', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backend API Build', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Migration Script', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Seed Generation', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Error Handling', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Logging Service', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Metrics Service', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Notification Svc', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Email Template', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'File Upload Svc', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Media Processing', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Image Resize Task', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Thumbnail Gen', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Search Indexer', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Full Text Search', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Query Optimization', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Explain Plan Study', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Index Refactoring', 7);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Constraint Review', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Foreign Key Check', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cleanup Old Data', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Partitioning Plan', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Storage Planning', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Capacity Review', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Growth Forecasting', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'DR Drill', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Failover Testing', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backup Recovery', 7);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SLA Definition', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Support Workflow', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Ticket Queue Setup', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Knowledge Base', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'External API Doc', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Dev Portal Setup', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Legal Review', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Compliance Audit', 14);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Acceptance', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Feedback Loop', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Final Release', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Post-Release Log', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Thank You Mailer', 1);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_external_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN estimated_revenue NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN custom_json_data TEXT;
ALTER TABLE users ADD COLUMN custom_preferences TEXT;
ALTER TABLE project_tasks ADD COLUMN metadata_info TEXT;
ALTER TABLE project_members ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN user_timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN task_summary TEXT;
ALTER TABLE project_members ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE users ADD COLUMN is_service_account BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN project_role_desc TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE users ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE users ADD COLUMN last_sync_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE users ADD COLUMN user_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE users ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE projects ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN user_rank INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE users ADD COLUMN status_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE project_members ADD COLUMN direct_report_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN skill_set_tags TEXT;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20)