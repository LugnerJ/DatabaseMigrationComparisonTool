DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER DEFAULT 1,
    description TEXT,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Jones', 'bob@company.com', 65000.00, 'HR');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', 1, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Setup AWS', 5, 'Configure VPC and Subnets');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Migrate DB', 5, 'Export and Import PostgreSQL data');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Testing', 3, 'Validate latency and throughput');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Documentation', 1, 'Update architecture manuals');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Final Launch', 4, 'Go live procedure');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Backup Setup', 2, 'Enable automated snapshots');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Monitoring', 3, 'Setup CloudWatch dashboards');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Security Audit', 4, 'Run vulnerability scanner');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'DNS Update', 5, 'Switch Route53 records');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Cleanup', 1, 'Remove temporary assets');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Client Review', 3, 'Present milestones');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Capacity Planning', 2, 'Forecast server usage');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Log Aggregation', 2, 'Centralize logs');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Auth Integration', 4, 'Connect SSO');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Error Handling', 3, 'Setup notification triggers');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Scaling Policy', 3, 'Autoscaling groups');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Cost Analysis', 2, 'Review monthly budget');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Performance Tuning', 4, 'Query optimization');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Deployment Script', 3, 'CI/CD pipeline');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Rollback Plan', 5, 'Develop revert strategy');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Internal Training', 2, 'Share knowledge base');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'UAT Environment', 4, 'Setup testing sandbox');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Patch Management', 3, 'Ensure latest OS updates');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Firewall Rules', 5, 'Restrict ingress traffic');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Email Alerts', 2, 'Configure SMTP alerts');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Resource Tagging', 1, 'Standardize tagging');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'API Key Rotation', 4, 'Secure credential management');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Load Balancer', 4, 'Configure SSL offloading');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Data Masking', 5, 'Anonymize PII data');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Dependency Update', 2, 'Update libraries');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Network Isolation', 5, 'Private subnet configuration');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Storage Optimization', 2, 'S3 lifecycle policies');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Database Indices', 3, 'Create primary indices');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Cache Layer', 3, 'Deploy Redis node');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Session Persistence', 3, 'Sticky sessions enabled');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Static Files', 1, 'Deploy CDN distribution');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Queue Handling', 4, 'Configure SQS queues');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Health Checks', 3, 'Implement endpoint probe');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Time Synchronization', 2, 'NTP configuration');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Encryption at Rest', 5, 'KMS key setup');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Access Control', 5, 'IAM role fine-tuning');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Service Discovery', 2, 'Consul setup');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Request Tracing', 3, 'OpenTelemetry integration');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Dead Letter Queues', 4, 'Handler for failed jobs');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Auto Scaling Limits', 3, 'Set min and max nodes');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Image Optimization', 2, 'Compress assets');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Cross Region Replication', 4, 'Sync to second region');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'API Throttling', 3, 'Rate limit configuration');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Compliance Check', 5, 'GDPR review');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Audit Logging', 4, 'Capture activity logs');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Latency Benchmarks', 2, 'Measure performance');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Integration Tests', 4, 'Automated smoke tests');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Dependency Mapping', 1, 'Chart service relationships');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'UI Component Library', 2, 'Sync design system');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Localization', 1, 'Support multi-language');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Accessibility Check', 3, 'WCAG compliance');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Feature Flag Setup', 3, 'LaunchDarkly integration');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Feedback Loop', 1, 'Collect user insights');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Beta Testing', 4, 'Distribute to testers');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Data Retention Policy', 2, 'Define life cycle');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Migration Dry Run', 5, 'Simulate full flow');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Communication Plan', 2, 'Notify stakeholders');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Post-Migration Sweep', 1, 'Clean up old data');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Final Reporting', 2, 'Compile end report');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Transition Handover', 3, 'Update operations team');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Project Sign-off', 5, 'Get management approval');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Archiving', 1, 'Backup to cold storage');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Vendor Review', 2, 'Evaluate tools used');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Budget Reconciliation', 3, 'Check actual vs budget');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Lessons Learned', 2, 'Retrospective meeting');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Closing Ceremony', 1, 'Team celebration');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Final Asset Inventory', 2, 'Catalog infrastructure');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'License Management', 2, 'Update software keys');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Compliance Sign-off', 5, 'Legal verification');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'System Shutdown', 5, 'Kill old instances');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Post-Mortem Doc', 3, 'Formal record creation');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Support Transition', 3, 'Hand over incidents');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Final Email Blast', 1, 'Notify users');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Resource Release', 2, 'Unassign staff');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Delete Temp DBs', 3, 'Wipe migration staging');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Revoke Permissions', 5, 'Cleanup IAM policies');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Close Tickets', 1, 'Clear Jira board');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Delete Repos', 1, 'Archive code repos');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Final Cleanup', 1, 'Empty trash bin');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Shutdown Jenkins', 1, 'Disable build jobs');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Final Audit', 4, 'Review security logs');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Update Wiki', 2, 'Seal the docs');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Close Accounts', 5, 'Close service accounts');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Unlink Services', 3, 'Break API connections');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Final Backup', 5, 'Last full dump');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Verify Integrity', 4, 'Checksum validation');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Secure Deletion', 5, 'Crypto-shred data');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Sign off', 5, 'Final project signature');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Log out', 1, 'System logout');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Shutdown terminal', 1, 'Power off');