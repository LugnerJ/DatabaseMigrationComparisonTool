DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1,
    office_location VARCHAR(100)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    certifications TEXT[],
    emergency_contact VARCHAR(255),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_dept INTEGER REFERENCES employees(employee_id),
    foundation_year INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER DEFAULT 3,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    allocated_percentage INTEGER DEFAULT 100,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    feedback_notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('John', 'Doe', 'john.doe@corp.com', 'New York');
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'London');
INSERT INTO departments (dept_name, budget, foundation_year) VALUES ('Engineering', 500000.00, 2010);
INSERT INTO departments (dept_name, budget, foundation_year) VALUES ('Marketing', 250000.00, 2012);
INSERT INTO projects (project_name, status) VALUES ('Database Migration', 'In Progress');
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Schema Design', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Data Scrubbing', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Performance Tuning', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Load Testing', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Security Audit', 10);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Documentation', 3);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Unit Testing', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Deployment', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('API Integration', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('UI Refinement', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Code Review', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Log Analysis', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Backup Strategy', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('CI/CD Setup', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Access Control', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Dependency Audit', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Monitoring Setup', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Error Handling', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Cache Policy', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Environment Config', 3);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('SSL Certificate', 2);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Network Topology', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Firewall Rules', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Patch Management', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Virtualization', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('User Training', 3);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Knowledge Base', 2);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Version Control', 3);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Issue Tracking', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Release Mgmt', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Vendor Liaison', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Contract Review', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Budget Approval', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Procurement', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Asset Tracking', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Inventory Audit', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Regulatory Compliance', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Data Retention', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Disaster Recovery', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Failover Test', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Analytics Dashboards', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Report Automation', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Email Alerts', 3);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Webhooks', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('OAuth Implementation', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Single Sign-On', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Session Management', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Token Refresh', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Rate Limiting', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Data Masking', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Anonymization', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Encryption Keys', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('TLS Handshake', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Load Balancer', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Kubernetes Pods', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Docker Images', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Helm Charts', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Service Mesh', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Storage Classes', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Persistent Volumes', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Horizontal Scaling', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Vertical Scaling', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Auto Healing', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Ingress Controller', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Egress Traffic', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('DNS Configuration', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Domain Routing', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('CDN Setup', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Static Assets', 3);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Blob Storage', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Object Lifecycle', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Cloud Functions', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Serverless Workflow', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Message Queues', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Pub/Sub Topics', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Event Listeners', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Schema Registry', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Transaction Logs', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Dead Letter Queues', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Retry Logic', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Idempotency Key', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Distributed Locking', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Sharding Key', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Read Replicas', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Write Master', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Partitioning Strategy', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Index Optimization', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Query Execution Plan', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Slow Query Logs', 6);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Database Migration', 7);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Data Consistency', 9);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Integrity Checks', 8);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Orphan Record Cleanup', 5);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Final Signoff', 4);
INSERT INTO project_tasks (task_description, complexity_score) VALUES ('Project Closing', 3)