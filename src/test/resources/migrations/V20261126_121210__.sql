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
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO departments (department_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, start_date, budget, department_id) VALUES ('Migration Alpha', '2023-01-01', 500000.00, 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Schema Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Migration', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Auth Implementation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Strategy', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Tests', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment Planning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stakeholder Review', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Cleanup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Configuration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Environment Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CI/CD Pipeline', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Error Handling', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Validation Logic', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Training', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Hardware Provisioning', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Network Configuration', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Storage Optimization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitoring Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Alerting Thresholds', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Compliance Check', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disaster Recovery', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Access Control', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Encryption at Rest', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Transit Security', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Session Management', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Trails', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Strategy', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Queue Management', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Bulk Data Import', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Delta Sync Logic', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rollback Plan', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-Migration Audit', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Optimization Review', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Signoff', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Legacy Decommission', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'License Management', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Vendor Communication', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Change Management', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Communication', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Internal Portal Update', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'KPI Tracking', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Project Metrics', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Resource Allocation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Budget Reconciliation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Risk Assessment', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dependency Mapping', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Version Control', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Branching Strategy', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Release Management', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Patching Policy', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Review', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Static Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dynamic Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Testing', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Testing', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UAT', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stress Testing', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Scanning', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dependency Updates', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Package Management', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Build Script Refactor', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Containerization', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Orchestration', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Scaling Policy', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Balancer Setup', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SSL/TLS Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'DNS Update', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CDN Configuration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'WAF Rules', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Aggregation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Metrics Dashboard', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Service Mesh', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feature Flag Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'A/B Testing', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Canary Deployment', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rollback Validation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Incident Response Plan', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-Mortem Policy', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Slack Integration', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Jira Sync', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Wiki Update', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Onboarding Docs', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Standard Operating Procedure', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Governance Review', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Compliance Reporting', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Logging', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Masking', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Retention Policy', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'GDPR Compliance', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Minimization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Data Export', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Shutdown Sequence', 5);
COMMIT;