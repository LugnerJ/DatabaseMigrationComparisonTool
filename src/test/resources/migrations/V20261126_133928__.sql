DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    owner_id INTEGER REFERENCES users_profiles(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_level VARCHAR(20)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
INSERT INTO organizations (name, industry) VALUES ('Alpha Corp', 'Tech');
INSERT INTO users_profiles (org_id, username, email) VALUES (1, 'admin_user', 'admin@alpha.com');
INSERT INTO projects (org_id, owner_id, project_name, budget_limit) VALUES (1, 1, 'Migration Project', 50000.00);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Database Schema Setup', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'User Management Implementation', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Security Audit', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Data Validation', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Integration Testing', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Deployment Preparation', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Documentation Draft', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Backlog Cleanup', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Report Generation', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Client Meeting', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Environment Sync', 11);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Log Monitoring', 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Refactoring', 13);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Patching', 14);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Backup Routine', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Access Control Review', 16);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Cleanup Old Data', 17);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Optimize Queries', 18);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Index Creation', 19);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Load Testing', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Performance Analysis', 21);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Cache Strategy', 22);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'API Documentation', 23);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Schema Migration Testing', 24);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Unit Test Coverage', 25);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Integration Test Coverage', 26);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'End-to-End Test Suite', 27);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Final Build', 28);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'QA Sign-off', 29);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Release Management', 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Go Live', 31);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Post Deployment Verification', 32);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Client Handover', 33);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Project Closure', 34);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Final Report Archive', 35);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Server Decommission', 36);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Log Rotation', 37);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Storage Expansion', 38);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Network Configuration', 39);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Domain Setup', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'SSL Certificate Setup', 41);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Firewall Rules', 42);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'VPN Access', 43);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'SSH Keys Management', 44);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'User Training', 45);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Training Material Update', 46);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Help Desk Setup', 47);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Knowledge Base Update', 48);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Service Level Agreement', 49);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Maintenance Window', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Version Control Setup', 51);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Branching Strategy', 52);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'CI/CD Pipeline Build', 53);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Secret Management', 54);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Environment Variables', 55);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Docker Container Setup', 56);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Orchestration Setup', 57);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Database Replication', 58);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Storage Backup Check', 59);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Disaster Recovery Plan', 60);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Business Continuity', 61);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Compliance Check', 62);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'GDPR Compliance', 63);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Audit Log Review', 64);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Password Policy Update', 65);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'MFA Implementation', 66);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'External Audit Support', 67);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Bug Triage', 68);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Performance Benchmarking', 69);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Code Review', 70);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Technical Debt Review', 71);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Legacy Code Migration', 72);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'API Gateway Setup', 73);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Monitoring Dashboard', 74);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Alerting System', 75);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Event Logging', 76);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Distributed Tracing', 77);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Load Balancing Setup', 78);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Static Asset Handling', 79);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Frontend Optimization', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Backend Scaling', 81);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Database Sharding', 82);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Message Queue Setup', 83);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Worker Process Setup', 84);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Background Job Queue', 85);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Service Mesh', 86);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Microservices Registration', 87);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Service Discovery', 88);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Circuit Breaker Pattern', 89);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Rate Limiting', 90);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Request Throttling', 91);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Caching Layer', 92);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Database Connection Pool', 93);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Read/Write Splitting', 94);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Schema Versioning', 95);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Data Consistency Check', 96);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Integrity Constraints', 97);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Foreign Key Optimization', 98);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Index Maintenance', 99);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Table Partitioning', 100);