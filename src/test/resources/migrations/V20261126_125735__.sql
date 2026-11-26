DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users_system(user_id),
    created_by VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    assignment_type VARCHAR(30)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_name VARCHAR(250) NOT NULL,
    details TEXT,
    complexity_score INTEGER DEFAULT 0,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    category VARCHAR(50),
    tags TEXT,
    review_status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users_system TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_user;
INSERT INTO users_system (username, email, is_admin) VALUES ('admin_root', 'admin@internal.local', TRUE);
INSERT INTO projects (title, description, budget, status, owner_id) VALUES ('Project Alpha', 'Main infrastructure upgrade', 50000.00, 'in-progress', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Initial Database Setup', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Migration Scripting', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Permission Verification', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'User Roles Definition', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Validation Logging', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Report Generation', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Cleanup Procedures', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Documentation Drafting', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Quality Assurance', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Deployment Planning', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Performance Tuning', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Backup Strategy', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Security Hardening', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Audit Logging', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Error Handling', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Load Testing', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Network Configuration', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'System Monitoring', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Cache Management', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'External API Integration', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Frontend Refinement', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Unit Testing', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Integration Testing', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'User Acceptance Test', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Deployment Automation', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Emergency Patching', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Resource Management', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Data Archiving', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Compliance Reporting', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Vendor Management', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Knowledge Transfer', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Version Control Setup', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Code Review Process', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Dependency Resolution', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Container Orchestration', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Workflow Optimization', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Database Schema Review', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Data Migration Verification', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Access Control Review', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Deployment Rollback Plan', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Stakeholder Briefing', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Client Feedback Loop', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Requirement Refinement', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'UI Prototyping', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'UX Research', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Design System Update', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Accessibility Check', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Cross-browser Testing', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Mobile Optimization', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'API Documentation', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Rate Limiting Config', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Request Throttling', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Telemetry Collection', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Dashboard Creation', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Alerting Thresholds', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Log Rotation Config', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Disaster Recovery Test', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Business Continuity Plan', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Encryption at Rest', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'SSL/TLS Certificate Rot', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Key Rotation Strategy', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Secrets Management', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Third-party Audit', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Regulatory Filing', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Capacity Planning', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Scaling Infrastructure', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Failover Mechanism', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Redundancy Verification', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Latency Optimization', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Database Sharding Plan', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Read Replica Setup', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Indexing Strategy', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Query Profiling', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Storage Optimization', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Cold Storage Migration', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Hot Data Cache Policy', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Eviction Strategy', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Load Balancer Tuning', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Session Affinity Config', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'SSL Termination', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Firewall Rule Update', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'VPC Peering', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Subnet Segmentation', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'IP Range Planning', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'DNS Management', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Content Delivery Setup', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Static Asset Minify', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Compression Policy', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Health Check Config', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Timeout Policy', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Retry Logic Dev', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Circuit Breaker Pattern', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Event Bus Setup', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Message Queue Tuning', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Dead Letter Queue Check', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Schema Registry Setup', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Serialization Design', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Deserialization Test', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Final Sign-off', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Go-Live Celebration', 1);
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;