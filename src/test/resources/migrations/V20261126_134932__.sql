DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE,
    revenue_usd NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50) UNIQUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_amount NUMERIC(12, 2),
    performance_rating INTEGER DEFAULT 3
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    status_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

GRANT SELECT ON companies TO audit_user;
GRANT SELECT ON departments TO audit_user;
GRANT SELECT ON employees TO audit_user;
GRANT SELECT ON projects TO audit_user;
GRANT SELECT ON project_members TO audit_user;
GRANT SELECT ON project_tasks TO audit_user;

INSERT INTO companies (name, tax_identifier) VALUES ('Acme Corp', 'TX-999-001');
INSERT INTO departments (dept_name, company_id) VALUES ('Engineering', 1);
INSERT INTO employees (first_name, last_name, dept_id) VALUES ('John', 'Doe', 1);
INSERT INTO projects (project_name, owner_id) VALUES ('Migration Alpha', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Database Setup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Schema Design', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('User Security', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Integration Test', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Data Validation', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Final Review', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Deployment Phase', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Rollback Plan', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Maintenance', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Logging Setup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Performance Tuning', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Indexing', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('API Hooks', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('UI Components', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Authentication Flow', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Authorization Logic', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Data Scrubbing', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Backup Strategy', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Compliance Check', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Encryption', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('SSL Config', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Documentation', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Training', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('QA', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('UAT', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Production Push', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Cleanup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Report Gen', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Dashboard', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Alerting', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Monitoring', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Load Testing', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Stress Testing', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Security Audit', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Dependency Audit', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Code Review', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Peer Review', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Merge Requests', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Branch Strategy', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Release Mgmt', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Hotfix Policy', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Versioning', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('API Versioning', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Cache Policy', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Session Mgmt', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Log Retention', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('DB Backup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Server Hardening', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Firewall Rules', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('VPC Config', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('IAM Roles', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Key Rotation', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Secret Management', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Environment Variables', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('CI/CD Pipeline', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Build Process', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Test Automation', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Linting', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Static Analysis', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Dependency Scan', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Containerization', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Orchestration', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Scaling Rules', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Load Balancing', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('DNS Config', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('CDN Setup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Metrics Tracking', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Heap Analysis', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('CPU Profiling', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Memory Leak Check', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Concurrency Tests', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Deadlock Analysis', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Transaction Logs', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Vacuum Strategy', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Partitioning Strategy', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Query Optimization', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Execution Plan Analysis', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Buffer Cache Analysis', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Index Bloat Check', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Sequence Reset', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('FK Consistency', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Data Sanitization', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Pii Masking', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Field Level Encryption', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Key Management Service', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Hardware Security Module', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('TLS Handshake Optimization', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Protocol Upgrade', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Legacy Support', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('API Gateway Setup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Rate Limiting', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Auth Tokens', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Refresh Tokens', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Blacklisting', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Whitelisting', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('User Impersonation', 1);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20) DEFAULT 'Low';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255)