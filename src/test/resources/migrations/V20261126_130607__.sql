DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    full_name VARCHAR(512),
    department VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(id),
    client_name VARCHAR(255),
    region VARCHAR(100),
    tags TEXT[],
    internal_ref_code VARCHAR(50),
    notes TEXT,
    last_audit_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    dependency_id INTEGER REFERENCES project_tasks(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_metadata TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email, full_name, department, is_admin) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 'IT', TRUE);
INSERT INTO projects (title, description, owner_id, status, budget) VALUES ('Migration Project', 'Data migration task', 1, 'active', 50000.00);
INSERT INTO project_metadata (project_id, client_name, region) VALUES (1, 'Global Client Inc', 'EMEA');
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Schema Design', 'Planning', 40);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Data Import', 'Execution', 120, 1);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Validation', 'QA', 20, 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Final Cleanup', 'Maintenance', 10, 3);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Reporting', 'Admin', 5, 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Backup Setup', 'Security', 8, 5);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Log Rotation', 'DevOps', 4, 6);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Audit Trails', 'Compliance', 12, 7);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'User Sync', 'IAM', 6, 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Permission Review', 'Security', 15, 9);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Optimization', 'Performance', 25, 10);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Docs Update', 'Documentation', 20, 11);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Stakeholder Demo', 'Communication', 2, 12);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Deployment', 'Release', 4, 13);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Post-Migration Support', 'Ops', 40, 14);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Handover', 'Ops', 8, 15);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Decommission Old System', 'Release', 16, 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Final Audit', 'Security', 10, 17);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Archive Logs', 'DevOps', 2, 18);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Success Meeting', 'Admin', 1, 19);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours, dependency_id) VALUES (1, 'Close Out', 'Admin', 1, 20);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Emergency Buffer', 'Contingency', 50);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Internal Review', 'Quality', 10);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'External Review', 'Quality', 10);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Budget Check', 'Finance', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Risk Assessment', 'Compliance', 5);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Vendor Check', 'Procurement', 3);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Infrastructure Scan', 'Ops', 5);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Network Test', 'NetOps', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Firewall Policy', 'Security', 6);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'IAM Role Audit', 'Security', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Token Rotation', 'Security', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Database Indexing', 'DBA', 10);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Table Partitioning', 'DBA', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Storage Expansion', 'Storage', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Backup Testing', 'Ops', 6);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Failover Test', 'Ops', 12);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Latency Benchmark', 'Perf', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Data Scrubbing', 'QA', 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Data Validation', 'QA', 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'User Onboarding', 'HR', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Training Material', 'Training', 20);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Knowledge Base', 'Documentation', 10);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'FAQ Page', 'Documentation', 5);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'System Welcome', 'UX', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Feedback Form', 'UX', 1);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Dashboard Mockup', 'UX', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Dashboard Implementation', 'Frontend', 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Analytics Integration', 'Frontend', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Performance Monitoring', 'Ops', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Error Tracking', 'DevOps', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Alert Rules', 'Ops', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Notification Logic', 'Backend', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'API Documentation', 'Dev', 10);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Load Test', 'Performance', 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Stress Test', 'Performance', 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Soak Test', 'Performance', 24);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Penetration Test', 'Security', 20);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Vulnerability Scan', 'Security', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Patching', 'Ops', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'License Review', 'Legal', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Contract Review', 'Legal', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Data Privacy Review', 'Legal', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Cookie Policy', 'Legal', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Terms of Service', 'Legal', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Accessibility Review', 'Design', 6);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Color Contrast Fixes', 'Frontend', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Keyboard Nav Fixes', 'Frontend', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Screen Reader Test', 'QA', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Language Localisation', 'Dev', 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Translation', 'Marketing', 16);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Image Assets', 'Design', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Brand Consistency', 'Design', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Style Guide Update', 'Design', 6);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Iconography', 'Design', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Component Library', 'Frontend', 20);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Unit Tests', 'Dev', 30);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Integration Tests', 'Dev', 20);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'End-to-End Tests', 'QA', 30);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Automation Framework', 'QA', 40);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Smoke Tests', 'QA', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Regression Test Suite', 'QA', 20);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'UAT Plan', 'QA', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'UAT Execution', 'QA', 20);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'UAT Feedback', 'QA', 8);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Hotfix Procedure', 'DevOps', 4);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Release Note Template', 'Marketing', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Release Announcement', 'Marketing', 2);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Internal Newsletter', 'HR', 1);
INSERT INTO project_tasks (project_id, title, task_type, estimated_hours) VALUES (1, 'Project Signoff', 'Admin', 4)