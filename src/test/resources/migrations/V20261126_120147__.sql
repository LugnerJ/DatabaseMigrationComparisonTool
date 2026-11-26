DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status VARCHAR(50),
    created_by INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO developer_user;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@company.com', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Project Alpha', 'Infrastructure migration', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Database Schema', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Audit', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation Generation', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'UI Component Design', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backend API integration', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Network Configuration', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backup Implementation', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Logging System', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Auth Module', 35);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Migration Script', 45);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Unit Testing', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Integration Testing', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Production Deployment', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Incident Response Plan', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Resource Planning', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Stakeholder Report', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Legacy Cleanup', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Audit Log Review', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Training Session', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Project Kickoff', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Risk Assessment', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Quality Assurance', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Code Review', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Bug Fixes', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Monitoring', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'System Scalability', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Feature Flag Setup', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Third Party Integration', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Compliance Check', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Frontend Refactor', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Endpoint Caching', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Indexing', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cache Strategy', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Server Hardening', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Containerization', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Orchestration Setup', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Secrets Management', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'CI/CD Pipeline', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Monitoring Dashboard', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Alerting System', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Traffic Analysis', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Balancing', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Replication', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Geo-Redundancy', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Storage Optimization', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Content Delivery', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SSL Renewal', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Patch Management', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Disaster Recovery', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Capacity Planning', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cost Optimization', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Budgeting', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Release Planning', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Versioning Strategy', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Change Management', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Communication Plan', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Stakeholder Meeting', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Status Updates', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Metrics Reporting', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Feedback Loop', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Iteration Planning', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Post Mortem', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Knowledge Sharing', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Team Building', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Mentorship', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Hiring Process', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Culture Development', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Tool Selection', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Library Evaluation', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Vendor Negotiation', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Licensing Review', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Asset Tracking', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Inventory Management', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Hardware Procurement', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Software Procurement', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Service Level Agreement', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Compliance Reporting', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Regulatory Review', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Policy Drafting', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Internal Audit', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'External Audit', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Vulnerability Scanning', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Penetration Testing', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Incident Simulation', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Business Continuity', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Retention Policy', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Privacy Review', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'GDPR Compliance', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Accessibility Review', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Localization Prep', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Internationalization', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Research', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Usability Testing', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Wireframe Creation', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Prototype Building', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Design System Update', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Style Guide Updates', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Asset Optimization', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Final Handover', 5);