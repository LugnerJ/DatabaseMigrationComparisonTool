DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department VARCHAR(100),
    phone_number VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER,
    organization_unit VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    work_hours_allocated INTEGER,
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    criticality_score INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT,
    feedback TEXT,
    review_required BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
INSERT INTO users_system (username, email, department, is_admin) VALUES ('admin_user', 'admin@company.com', 'IT', TRUE);
INSERT INTO projects (project_name, project_code, budget, status) VALUES ('Alpha Project', 'ALPH-001', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Initial Setup', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Database Setup', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'API Integration', 40 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'UI Development', 60 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Testing Phase', 30 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Documentation', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Deployment', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Post-Launch Support', 50 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Security Audit', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Client Review', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Phase 2 Planning', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Performance Optimization', 35 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Bug Fixing', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'User Training', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Final Reporting', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Cloud Migration', 45 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Logging Implementation', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Monitoring Setup', 18 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Cache Strategy', 14 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Backup Config', 8 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'CI/CD Pipeline', 22 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Containerization', 30 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Load Balancing', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'CDN Setup', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'SSL Certificate', 2 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Domain Routing', 3 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Email Notifications', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Auth Service', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Profile Management', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Settings Page', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Dashboard UI', 30 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Analytics Charts', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Report Export', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Data Validation', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Input Sanitization', 8 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Role Permissions', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Search Function', 18 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Filter Logic', 14 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Sort Logic', 6 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Pagination', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Loading States', 4 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Error Handling', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Form Validation', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Image Upload', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'File Processing', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Thumbnail Gen', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Storage Config', 7 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'CDN Integration', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Audit Logs', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'History Tracking', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Version Control', 2 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Dependencies', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'License Check', 3 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Coding Standards', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Code Review', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Merge Requests', 2 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Branch Policy', 3 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Internal Tools', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Admin Panel', 30 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'System Settings', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Log Rotation', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Metrics Collection', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Alerting System', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Dashboards', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'SLI Tracking', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Incident Response', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Post-Mortem', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Knowledge Base', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Customer Support', 40 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'FAQ Pages', 8 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Chat Bot', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Feedback Loop', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Survey Tools', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Data Analysis', 30 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Reporting Engine', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Scheduled Jobs', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Notification Service', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'SMS Gateway', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Push Services', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Socket Server', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Real-time Updates', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Event Sourcing', 30 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Command Query', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Distributed Lock', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Message Queue', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Worker Nodes', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Auto Scaling', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Health Checks', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Circuit Breaker', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Retries Strategy', 8 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Dead Letter Q', 12 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Service Mesh', 25 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Secrets Mgmt', 10 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Key Rotation', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Env Variables', 3 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Docker Compose', 5 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Helm Charts', 15 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'K8s Config', 20 FROM projects WHERE project_code = 'ALPH-001';
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT project_id, 'Service Discovery', 10 FROM projects WHERE project_code = 'ALPH-001'