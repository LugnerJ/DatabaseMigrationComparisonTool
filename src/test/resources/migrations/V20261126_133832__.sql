DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences JSON,
    rating INTEGER DEFAULT 0,
    hourly_rate NUMERIC(10, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority_level INTEGER DEFAULT 1,
    metadata_info JSON,
    is_public BOOLEAN DEFAULT FALSE,
    created_by VARCHAR(255)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1,
    note TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    difficulty_score INTEGER,
    feedback_text TEXT,
    tags VARCHAR(255)[],
    version_code VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
INSERT INTO users (username, email, bio, hourly_rate) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 100.50);
INSERT INTO users (username, email, bio, hourly_rate) VALUES ('junior_dev', 'dev@corp.com', 'Junior Developer', 45.00);
INSERT INTO projects (title, description, budget, status) VALUES ('Alpha Project', 'Core System Migration', 50000.00, 'active');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Project Lead');
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Initialize Database Schema', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Configure Networking', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Security Audit', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Backup Strategy', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'User Roles Setup', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Log Aggregation', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Documentation Review', 1);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Dependency Update', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Performance Tuning', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Email Integration', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'API Gateway Deployment', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Edge Caching', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Load Balancer Scaling', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Monitoring Dashboard', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'SSL Renewal', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Client Onboarding', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Payment Gateway', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Reporting Engine', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Mobile Synchronization', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Data Archiving', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Cache Invalidation Logic', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Search Indexing', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'User Profile Sync', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'File Upload Handler', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Notification Service', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Export PDF Feature', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Chart Generation', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Localization Strings', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Accessibility Check', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Session Persistence', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'JWT Validation', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'CORS Configuration', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Rate Limiting', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Error Logging', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Retry Mechanism', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Webhook Receiver', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Websocket Hub', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Cron Job Scheduler', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Input Sanitization', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Output Encoding', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Audit Trail Storage', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Environment Variables', 1);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Docker Containerization', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Kubernetes Manifests', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'CI/CD Pipeline', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Unit Test Suite', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Integration Tests', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Load Testing', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Regression Scripting', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Data Migration Script', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Schema Validation', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Stored Procedures', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'View Optimization', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Index Refinement', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Vacuum Strategy', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Query Profiling', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Connection Pooling', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Read Replica Setup', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Failover Testing', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Disaster Recovery', 10);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Data Masking', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Encryption At Rest', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Key Rotation', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Audit Log Rotation', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Dependency Audit', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Package Updates', 1);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Vulnerability Scanning', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Compliance Reporting', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'GDPR Compliance', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Accessibility Remediation', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'SEO Metadata', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Analytics Integration', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Tag Manager', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'A/B Testing Module', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'User Feedback Loop', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Support Ticket System', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Knowledge Base', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Internal Chat', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Video Conference API', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Screen Sharing Logic', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Real-time Whiteboard', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Collaborative Editor', 10);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Offline Mode Support', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'PWA Conversion', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Push Notifications', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Deep Linking', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Dynamic Asset Resizing', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Image Compression', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Video Transcoding', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Audio Processing', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Speech To Text', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Natural Language Processing', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Sentiment Analysis', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Entity Extraction', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Semantic Search', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Recommendation Engine', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_score) VALUES (1, 'Predictive Analytics', 10)