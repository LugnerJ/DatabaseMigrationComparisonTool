DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_dev', 'bob@company.com', 1);

INSERT INTO projects (title, budget, start_date, manager_id, status) 
VALUES ('Cloud Migration', 50000.00, '2023-01-01', 1, 'IN_PROGRESS');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Setup Infrastructure', 'Provision base cloud resources', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Database Setup', 'Initialize production cluster', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'CI/CD Pipeline', 'Implement Jenkins workflows', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Monitoring', 'Configure Prometheus alerts', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Backup Policy', 'Establish RPO and RTO', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Security Audit', 'Penetration testing', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Documentation', 'Write API docs', 4, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Load Testing', 'Benchmark API throughput', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'DNS Configuration', 'Update records', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Domain Migration', 'Switch traffic', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'SSL Certs', 'Configure LetEncrypt', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Cost Optimization', 'Reduce instance types', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Log Analysis', 'Configure ELK stack', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'User Training', 'Demo system', 4, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Post Mortem', 'Review findings', 5, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Final Signoff', 'Legal validation', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Cleanup', 'Delete unused images', 4, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Versioning', 'Tag releases', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Caching', 'Implement Redis layer', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Web Server', 'Tune Nginx', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Asset Optimization', 'Minify JS', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Compression', 'Enable Gzip', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Error Pages', 'Setup custom 404', 4, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Maintenance Mode', 'Enable splash page', 5, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Health Check', 'Implement heartbeat', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Firewall Rules', 'Restrict port access', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'SSH Access', 'Rotate keys', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Environment Vars', 'Secret management', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'VPC Peering', 'Connect clusters', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Load Balancer', 'SSL offloading', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Scaling', 'Auto scaling config', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Region Setup', 'Multi-zone setup', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Compliance', 'GDPR checklist', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'QA Phase', 'Integration testing', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'UAT', 'User Acceptance', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Staging Build', 'Prepare demo', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Prod Release', 'Final deployment', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Verification', 'Smoke testing', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Rollback Plan', 'Test procedure', 1, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Status Report', 'Daily briefing', 4, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Client Sync', 'Meeting minutes', 4, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Feedback Loop', 'Incorporate changes', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Hotfix Procedure', 'Emergency patch flow', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Resource Allocation', 'Assign developers', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Budget Tracking', 'Financial review', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Time Logging', 'Update Jira', 5, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Sprint Planning', 'Task breakdown', 2, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Backlog Grooming', 'Remove duplicates', 3, 'OPEN');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status)
VALUES (1, 2, 'Retrospective', 'Process improvement', 4, 'OPEN');

ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20) DEFAULT 'ID-' || floor(random() * 1000000)::text;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20) DEFAULT 'BASE';
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50) DEFAULT 'INTERNAL';
ALTER TABLE departments ADD COLUMN region VARCHAR(50) DEFAULT 'EMEA';
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'EN';
ALTER TABLE projects ADD COLUMN phase VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE departments ADD COLUMN site_location VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verified_by_user_id INTEGER REFERENCES user_profiles(id)