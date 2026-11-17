DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Alpha Project', 'Core architecture', 50000.00, 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Initial Setup', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Database Schema', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'API Design', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Documentation', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Security Audit', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Deployment Script', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'User Auth Module', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'UI Components', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'State Management', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'CI/CD Pipeline', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Performance Test', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Error Handling', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Unit Tests', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Integration Tests', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Acceptance Tests', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Refactoring', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Asset Optimization', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Caching Layer', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Logging Service', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Analytics Integration', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Email Service', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Notification System', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Search Indexing', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'File Upload System', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Backup Logic', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Data Migrations', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Localization', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Accessibility', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'SEO Optimization', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Webhooks', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Rate Limiting', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Payload Validation', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Session Management', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Encryption at Rest', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Key Rotation', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Audit Logging', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Role Based Access', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'OAuth Provider', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'MFA Implementation', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cookie Policy', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Privacy Policy', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Terms of Service', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Contact Form', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Footer Links', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Navbar Design', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Dark Mode', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Theme Engine', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Responsive Layout', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Asset Compression', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Global Constants', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Utility Library', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Custom Hooks', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Error Boundary', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Loading Spinners', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Toast Notifications', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Modal Components', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Form Validation', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Autocomplete', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Date Pickers', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Select Boxes', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Checkboxes', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Radio Buttons', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'File Inputs', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Rich Text Editor', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Chart Library', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Dashboard Stats', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Data Tables', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Virtual Scrolling', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Lazy Loading', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Code Splitting', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Bundling Optimization', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Service Worker', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'PWA Manifest', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Offline Support', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Websockets', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Message Queue', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Worker Threads', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Job Scheduler', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cron Jobs', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Redis Cache', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'DB Connection Pool', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Read Replicas', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Primary DB HA', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Load Balancing', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Auto Scaling', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Health Checks', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Observability', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Distributed Tracing', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Alerting System', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Incident Response', 1, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Post-Mortem Docs', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Knowledge Base', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Project Board', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Client Meetings', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Stakeholder Update', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Feature Demo', 3, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Final Sign-off', 1, 'Pending', 1);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Normal';
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER[] DEFAULT '{}';
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN production_url TEXT;
ALTER TABLE projects ADD COLUMN staging_url TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(50)[];
ALTER TABLE project_tasks ADD COLUMN git_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN pull_request_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(50)[];
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN closed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN started_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN last_commented_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 100;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20) DEFAULT 'Hours';
ALTER TABLE project_tasks ADD COLUMN external_link TEXT;
ALTER TABLE project_tasks ADD COLUMN video_link TEXT;
ALTER TABLE project_tasks ADD COLUMN design_link TEXT;
ALTER TABLE project_tasks ADD COLUMN is_emergency BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN impact_area VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN business_value INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN customer_feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retrospective_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN kpi_metric VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN health_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN scalability_impact INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reference_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN transition_log TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'Private';
ALTER TABLE project_tasks ADD COLUMN subscriber_ids INTEGER[];
ALTER TABLE project_tasks ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN next_run_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN source_node_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN target_node_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN node_connection_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN archive_reason VARCHAR(255)