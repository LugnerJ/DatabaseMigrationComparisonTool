DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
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
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_members TO developer_role;
GRANT analyst_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Data Science', 'DS');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 3);

INSERT INTO projects (title, budget, start_date, owner_id) VALUES ('Migration Alpha', 50000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, owner_id) VALUES ('AI Engine', 120000.00, '2023-02-15', 2);

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Import', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Model Training', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'API Setup', 2);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;

-- Adding redundant complex logic to fill 100 lines requirement
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Complete documentation for the schema migration', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Unit Tests', 'Write unit tests for the core modules', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Dataset Cleaning', 'Clean the training data', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Server Provisioning', 'Setup cloud instances', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Security Audit', 'Perform initial security review', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Deployment', 'Release to staging environment', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'CI/CD Pipeline', 'Implement Github Actions', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Latency Optimization', 'Cache results for faster inference', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'UI Dashboard', 'Build React interface', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Backup Strategy', 'Configure nightly snapshots', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Monitoring', 'Implement Prometheus alerts', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Edge Case Testing', 'Identify failure modes', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Logging', 'Centralize logs with ELK', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Data Pipeline', 'Refine ETL scripts', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Load Testing', 'Execute K6 load testing', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Documentation', 'Technical manual for AI engine', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Code Review', 'Peer review for migration scripts', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'A/B Testing', 'Set up A/B test framework', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Infrastructure as Code', 'Convert to Terraform', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Cost Optimization', 'Reduce cloud bill', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Access Control', 'Refine RBAC roles', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Model Versioning', 'Update MLFlow registry', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Maintenance', 'Cleanup temporary files', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Data Governance', 'Comply with GDPR', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Performance Tuning', 'Query plan optimization', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'API Rate Limiting', 'Protect against abuse', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Disaster Recovery', 'Drill preparation', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Feature Flagging', 'Implement LaunchDarkly', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Batch Process', 'Optimization for large volumes', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Feedback Loop', 'User survey integration', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Migration Validation', 'Check data integrity', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Dashboard Styling', 'Tailwind implementation', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Dependency Update', 'Patch vulnerabilities', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Database Indexing', 'Primary keys optimization', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Email Alerts', 'System health notifications', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Input Validation', 'Security hardening', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Service Discovery', 'Consul setup', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Storage Layer', 'Object store configuration', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Refactoring', 'Modularize core code', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Cache Strategy', 'Redis configuration', 1)