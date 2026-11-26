DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    website_url VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    job_title VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    bio TEXT,
    last_login TIMESTAMP,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    budget NUMERIC(15, 2),
    summary TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    profile_id INTEGER REFERENCES profiles(id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(100),
    priority_level INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON organizations TO team_member;
GRANT SELECT ON profiles TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT ON project_members TO team_member;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO team_member;

INSERT INTO organizations (name, industry, established_date, website_url, description) 
VALUES ('Tech Corp', 'Technology', '2020-01-01', 'https://techcorp.example.com', 'Global tech leader');

INSERT INTO profiles (org_id, full_name, email, job_title) 
VALUES (1, 'Alice Smith', 'alice@techcorp.example.com', 'Manager');

INSERT INTO projects (org_id, title, status, budget) 
VALUES (1, 'Cloud Migration', 'Active', 50000.00);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Setup DB', 'Initialize PostgreSQL clusters', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Configure Networking', 'VPC and Subnet setup', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Data Backup Strategy', 'Implement WAL archiving', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Security Audit', 'Perform penetration testing', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Logging Setup', 'Configure ELK stack', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'User Roles', 'Define RBAC structure', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Monitor Setup', 'Enable Prometheus alerts', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Cache Layer', 'Implement Redis clusters', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'API Documentation', 'Generate Swagger files', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Frontend Setup', 'React environment init', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Load Balancer', 'Nginx config update', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'SSL Renewal', 'Setup LetEncrypt', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'CI/CD Pipeline', 'Jenkins migration', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Docker Images', 'Create base images', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Testing', 'Run unit tests', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Deployment', 'Canary release', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Post-launch Review', 'Team retrospective', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Training', 'Provide docs to staff', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Scaling', 'Auto-scaling groups', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Archiving', 'Legacy data dump', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Refactor Auth', 'JWT token rotation', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'DB Indexes', 'Optimize query plans', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Assets Optimization', 'Compress images', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Localization', 'Add support for Spanish', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Webhooks', 'Configure payload handlers', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Search Engine', 'ElasticSearch integration', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Metrics', 'Dashboard finalization', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Quality Check', 'Regression testing', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Cleanup', 'Remove temporary keys', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Client Sync', 'Final data sync', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Handover', 'Client meeting', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Support Doc', 'Create KB articles', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Bug Fixes', 'Triage issue tracker', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Feedback Loop', 'Send surveys', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Performance Tuning', 'CPU profiling', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Dependency Update', 'Patch security vulnerabilities', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Cloud Cost Review', 'Reduce infra spend', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Team Workshop', 'Tech knowledge sharing', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Feature Flag Setup', 'Launch Darkly sync', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Rate Limiting', 'IP throttling', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'SEO Audit', 'Improve site ranking', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Cookie Policy', 'Legal compliance', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Uptime Monitor', 'Pingdom integration', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Error Tracking', 'Sentry setup', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Email Templates', 'Sendgrid layout redesign', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Export Tool', 'Csv report generator', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Dashboard Stats', 'Business intelligence hooks', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Mobile Responsive', 'CSS grid cleanup', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Accessibility', 'W3C compliance test', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Theme Switcher', 'Dark mode support', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Export Format', 'PDF report adjustments', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Cache Purge', 'CDN invalidation script', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Database Clone', 'Staging env refresh', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Version Control', 'Git flow adjustment', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Internal Portal', 'Wiki updates', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Compliance Check', 'SOC2 reporting', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Hardware Swap', 'Server migration steps', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Firmware Update', 'Security patch', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Load Test', 'Apache JMeter runs', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Stress Test', 'Breakpoint analysis', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Network Topology', 'Diagram updates', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Incident Response', 'Runbook creation', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Backup Validation', 'Restoration drill', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Access Management', 'Revoke temporary keys', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Session Timeout', 'OAuth session lifecycle', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Cookie Flags', 'Secure attributes', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'CORS Policy', 'Whitelisting domains', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Content Security', 'CSP policy implementation', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Input Validation', 'SQLi prevention review', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'XSS Protection', 'Output encoding check', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Audit Logging', 'DB audit stream setup', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Secret Rotation', 'KMS key management', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Encryption', 'Rest data encryption', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Transport Security', 'TLS 1.3 enforcement', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Certificate Mgmt', 'Auto renewal certs', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Intrusion Detection', 'Snort configuration', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Log Aggregation', 'CloudWatch integration', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Alert Routing', 'PagerDuty schedule set', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Status Page', 'Public status indicator', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Failover Test', 'Region migration drill', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Capacity Planning', 'Cloud usage forecasts', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Code Standards', 'Linting rule set', 4);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Branching Strategy', 'Git flow enforcement', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Artifact Registry', 'Artifactory setup', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Deployment Script', 'Bash deploy wrapper', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Rollback Strategy', 'Automated revert flow', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Canary Settings', 'Traffic shift logic', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Blue/Green Switch', 'DNS entry automation', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Environment Sync', 'Parity check scripts', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Infrastructure Code', 'Terraform modules', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'State Management', 'S3 backend locking', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Resource Tagging', 'Cost allocation tags', 3);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Orchestration', 'Kubernetes cluster set', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Pod Autoscaler', 'HPA thresholds', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Ingress Rules', 'Load balancer rules', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Network Policy', 'Kubernetes firewalling', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Persistent Volume', 'Storage classes', 2);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Secret Injection', 'Vault sidecars', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Metrics Service', 'Prometheus operator', 1);

INSERT INTO project_tasks (project_id, title, description, priority_level) 
VALUES (1, 'Dashboard Import', 'Grafana provisioning', 1)