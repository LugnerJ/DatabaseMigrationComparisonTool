DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_user_1;
DROP USER IF EXISTS service_user_2;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100) UNIQUE,
    headquarters_city VARCHAR(100),
    annual_revenue NUMERIC(15, 2),
    support_email VARCHAR(255),
    website_url VARCHAR(255)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_title VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50),
    priority_level INT,
    manager_name VARCHAR(255),
    description TEXT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    full_name VARCHAR(255),
    role_title VARCHAR(100),
    hourly_rate NUMERIC(10, 2),
    is_full_time BOOLEAN,
    department_code VARCHAR(20),
    hire_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to_member_id INT REFERENCES project_members(member_id),
    deadline_date DATE,
    complexity_index INT,
    notes TEXT
);

CREATE USER service_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_user_1;

GRANT SELECT ON TABLE organizations TO service_user_2;
GRANT SELECT ON TABLE projects TO service_user_2;
GRANT SELECT ON TABLE project_members TO service_user_2;
GRANT SELECT ON TABLE project_tasks TO service_user_2;

INSERT INTO organizations (org_id, org_name, tax_identifier, headquarters_city, annual_revenue) VALUES (1, 'Alpha Tech', 'TX-9901', 'San Francisco', 500000.00);
INSERT INTO organizations (org_id, org_name, tax_identifier, headquarters_city, annual_revenue) VALUES (2, 'Beta Systems', 'TX-9902', 'Austin', 750000.00);
INSERT INTO organizations (org_id, org_name, tax_identifier, headquarters_city, annual_revenue) VALUES (3, 'Gamma Dynamics', 'TX-9903', 'Seattle', 1200000.00);

INSERT INTO projects (project_id, org_id, project_title, budget_limit, status_code, priority_level) VALUES (101, 1, 'Cloud Migration', 50000.00, 'ACTIVE', 1);
INSERT INTO projects (project_id, org_id, project_title, budget_limit, status_code, priority_level) VALUES (102, 1, 'UI Overhaul', 25000.00, 'PENDING', 2);
INSERT INTO projects (project_id, org_id, project_title, budget_limit, status_code, priority_level) VALUES (103, 2, 'Data Pipeline', 100000.00, 'ACTIVE', 1);

INSERT INTO project_members (member_id, project_id, full_name, role_title, hourly_rate, is_full_time) VALUES (1001, 101, 'Alice Smith', 'Lead Engineer', 150.00, TRUE);
INSERT INTO project_members (member_id, project_id, full_name, role_title, hourly_rate, is_full_time) VALUES (1002, 101, 'Bob Jones', 'QA Engineer', 90.00, TRUE);
INSERT INTO project_members (member_id, project_id, full_name, role_title, hourly_rate, is_full_time) VALUES (1003, 103, 'Charlie Brown', 'Data Architect', 200.00, FALSE);

INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed, assigned_to_member_id) VALUES (5001, 101, 'Setup S3 Buckets', 10, 8, TRUE, 1001);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed, assigned_to_member_id) VALUES (5002, 101, 'IAM Role Policy', 5, 5, TRUE, 1001);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed, assigned_to_member_id) VALUES (5003, 103, 'Kafka Configuration', 40, 0, FALSE, 1003);

ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN contact_name VARCHAR(100);
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN employee_count INT;
ALTER TABLE organizations ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE organizations ADD COLUMN last_audit_date DATE;
ALTER TABLE organizations ADD COLUMN tier_level INT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN requires_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;