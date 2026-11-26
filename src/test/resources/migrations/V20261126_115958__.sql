DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(100),
    rank_level INTEGER DEFAULT 1,
    preferences_data TEXT,
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES users(user_id),
    category VARCHAR(100),
    tags TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference_id VARCHAR(50),
    client_name VARCHAR(255),
    objective TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contribution_weight FLOAT,
    notes TEXT,
    is_lead BOOLEAN DEFAULT FALSE,
    efficiency_score FLOAT,
    primary_contact BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours FLOAT,
    actual_hours FLOAT,
    difficulty_level INTEGER,
    dependency_task_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    severity VARCHAR(20),
    feedback_notes TEXT,
    attachments_path TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    qa_passed BOOLEAN DEFAULT FALSE,
    reviewer_id INTEGER REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;
INSERT INTO users (username, email, full_name, department) VALUES ('admin_sys', 'admin@corp.com', 'System Administrator', 'IT');
INSERT INTO projects (name, description, status, priority) VALUES ('Alpha Infrastructure', 'Cloud migration project', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Database Schema Setup', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Network Configuration', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Auth Integration', 'IN_PROGRESS', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'UI Component Library', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'API Security Hardening', 'OPEN', 9);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Backup Strategy', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Monitoring Setup', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'CI/CD Pipeline', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Container Orchestration', 'OPEN', 9);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Load Balancer Config', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Service Discovery', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Log Aggregation', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Global DNS Update', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Security Audit', 'OPEN', 10);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'User Training', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Documentation', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Load Testing', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Penetration Testing', 'OPEN', 9);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Disaster Recovery Plan', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Cost Optimization', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Compliance Reporting', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Client Feedback Loop', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Version Control Policy', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Release Management', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Data Migration Script', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Integrity Check', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Cleanup Old Assets', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Internal Knowledge Base', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Access Control Review', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Final UAT', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Production Handover', 'OPEN', 9);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Post-Launch Support', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Post-Mortem Analysis', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Feature Flag Setup', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Edge Caching', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'CDN Configuration', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'TLS Certificate Renewal', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Auto-Scaling Rules', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Resource Tagging', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Infrastructure as Code', 'OPEN', 9);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Secret Management', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Secret Rotation', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'SSH Access Hardening', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Vulnerability Scanning', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Incident Response Prep', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Communication Plan', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Stakeholder Meeting', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Risk Assessment', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Dependency Mapping', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Backlog Grooming', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Standup Coordination', 'OPEN', 1);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Sprint Planning', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Retrospective', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Code Review Process', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Branching Strategy', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Test Coverage Metrics', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'End-to-End Testing', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Unit Testing', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Integration Testing', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Regression Testing', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Smoke Testing', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Performance Baseline', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Stress Testing', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Scalability Analysis', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Database Indexing', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Query Optimization', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Schema Migration', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Caching Layer', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Session Persistence', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Real-time Analytics', 'OPEN', 9);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Data Export Tool', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Reporting Engine', 'OPEN', 8);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Dashboard UI', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Mobile Responsive View', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Accessibility Check', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'SEO Configuration', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Marketing Copy', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Terms of Service Update', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Privacy Policy Update', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Cookie Banner', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Analytics Integration', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Conversion Tracking', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'User Feedback Widget', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Support Ticket System', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'FAQ Page', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Onboarding Flow', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Welcome Email Template', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Password Reset Flow', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Social Auth', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Two-Factor Auth', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Audit Logging', 'OPEN', 7);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Compliance Export', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Legal Review', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Finance Approval', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Vendor Negotiation', 'OPEN', 6);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Contract Drafting', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Budget Reconciliation', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Final Project Closure', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Archive Old Data', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Final Sign Off', 'OPEN', 1);
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (1, 'Success Celebration', 'OPEN', 1)