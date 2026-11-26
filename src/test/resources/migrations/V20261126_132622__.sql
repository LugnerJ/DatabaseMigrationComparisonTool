DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS migration_user;

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    headcount_limit INTEGER,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(512) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    full_name VARCHAR(255),
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    deadline DATE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    difficulty_score INTEGER,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO manager_role;

GRANT SELECT ON companies TO analyst_role;
GRANT SELECT ON company_departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO migration_user;

INSERT INTO companies (name, tax_id) VALUES ('Global Tech Corp', 'TAX-100-999');
INSERT INTO company_departments (company_id, name, budget) VALUES (1, 'Engineering', 5000000.00);
INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@corp.com', 'hashed_val_01');
INSERT INTO user_profiles (user_id, full_name) VALUES (1, 'System Administrator');
INSERT INTO projects (department_id, title, start_date) VALUES (1, 'Core Infrastructure Migration', CURRENT_DATE);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Schema Refactoring', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Index Optimization', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Role Auditing', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Security Hardening', 9);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Query Profiling', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Connection Pooling', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Backup Verification', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Latency Reduction', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Cache Implementation', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Log Rotation Setup', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Monitoring Integration', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Alerting Rules', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Dashboard Creation', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Documentation Review', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Final UAT', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Client Onboarding', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'API Documentation', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Load Testing', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Stress Testing', 9);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Performance Tuning', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Code Review', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Unit Testing', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Integration Testing', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'End-to-End Testing', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Regression Testing', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Smoke Testing', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Deployment Planning', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Rollback Strategy', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Feature Flagging', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Database Sharding', 10);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Read Replica Setup', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Write Master HA', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Storage Migration', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Audit Logging', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Encryption at Rest', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Encryption in Transit', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Key Rotation', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Access Token Revocation', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Session Timeout Config', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Rate Limiting', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'WAF Configuration', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'DDoS Protection', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Certificate Management', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'DNS Setup', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'VPN Access', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Internal Portal Dev', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Client Portal Dev', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Mobile App API', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Web App Frontend', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Backend Microservice', 9);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Message Queue Setup', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Worker Node Scaling', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Data Consistency Check', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Orphan Data Cleanup', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Schema Versioning', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Post-Migration Cleanup', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Knowledge Base Update', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Training Session', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Project Signoff', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Legacy Support', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'External Audits', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Regulatory Compliance', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Disaster Recovery Drill', 9);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Failover Test', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Recovery Point Obj', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Recovery Time Obj', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Capacity Planning', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Vendor Review', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Hardware Procurement', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Software Licensing', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Asset Tagging', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Physical Site Security', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Firewall Policy Review', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'IP Range Management', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Subnet Planning', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Cloud Foundation Setup', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Terraform Module Dev', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'CI/CD Pipeline Fix', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Containerization', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Orchestration Rules', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Service Mesh Config', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Secret Management', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Log Aggregation', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Trace Analysis', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Health Checks', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Auto-Scaling Policy', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Load Balancer Tuning', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'CDN Setup', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Edge Caching', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Protocol Upgrade', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Dependency Update', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Technical Debt Repay', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'User Feedback Loop', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Final Deployment', 9);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Post-Launch Monitor', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Closure Meeting', 1)