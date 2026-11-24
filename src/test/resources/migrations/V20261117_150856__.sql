DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'viewer',
    phone_number VARCHAR(20),
    address TEXT,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT DEFAULT 1,
    client_name VARCHAR(255),
    department VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INT REFERENCES users(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_role VARCHAR(100),
    access_level INT DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50),
    category VARCHAR(100),
    tags TEXT[],
    is_blocked BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO users (username, email, full_name, role) VALUES ('admin', 'admin@sys.local', 'System Admin', 'admin');
INSERT INTO projects (name, description, status) VALUES ('Project Alpha', 'The primary development initiative', 'active');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Database Setup', 'in_progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Implement User Authentication', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Develop API Endpoints', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Configure Load Balancer', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup CI/CD Pipeline', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Unit Test Coverage', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Integration Testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Audit', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Documentation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'UAT Deployment', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Go Live Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Migration Plan', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Requirements Gathering', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Team Kickoff Meeting', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Tech Stack Selection', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Environment Provisioning', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Schema Design', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Design', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'UI/UX Mockups', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Repository Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Development Environment Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Project Charter Drafting', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Stakeholder Analysis', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Risk Assessment', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Resource Planning', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Communication Plan', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Budget Approval', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Governance Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Access Control List Design', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Privacy Review', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Disaster Recovery Plan', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup Strategy', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Logging Configuration', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Monitoring Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Alerting Thresholds', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Incident Response Protocol', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Vendor Selection', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Contract Negotiation', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Service Level Agreement', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Project Charter Sign-off', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Budget Reconciliation', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Quality Assurance Planning', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Release Management Process', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Version Control Strategy', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Code Review Guidelines', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Coding Standards', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Architecture Review', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Scalability Analysis', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Review', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Accessibility Review', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Internationalization Strategy', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Legal Compliance Check', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Operational Readiness Review', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Post-Implementation Review', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Lessons Learned', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Reporting', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Project Closure Ceremony', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Archiving Documentation', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Asset Disposal', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Knowledge Transfer', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'System Handover', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Client Acceptance', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Project Audit', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Support Transition', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Warranty Period Initiation', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Payment Processing', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Team Decommissioning', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Feedback Loop Analysis', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Post-Mortem Meeting', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Stakeholder Briefing', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'System Health Baseline', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Policy Enforcement', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Access Audit', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Infrastructure Patching', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Certificate Rotation', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Indexing', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Log Rotation Config', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Metrics Collection Start', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dashboard Configuration', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Email Notification Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Webhooks Implementation', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Rate Limiting', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Input Sanitization', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Output Encoding', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CSRF Protection', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CORS Policy Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'HTTPS Redirection', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secret Management', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Encryption at Rest', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit Logging', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Activity Tracking', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Error Monitoring', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Health Checks', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load Testing', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Stress Testing', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Regression Testing', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Sanity Testing', 'completed');