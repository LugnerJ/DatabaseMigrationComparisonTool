DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_profiles;
DROP TABLE IF EXISTS organization_categories;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE organization_categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INT
);

CREATE TABLE organization_profiles (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    category_id INT REFERENCES organization_categories(category_id),
    foundation_date DATE,
    website_url VARCHAR(500),
    headquarters_address TEXT,
    employee_count INT,
    tax_identifier VARCHAR(100),
    is_publicly_traded BOOLEAN,
    annual_revenue NUMERIC(15, 2),
    notes TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES organization_profiles(org_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INT,
    project_code VARCHAR(50) UNIQUE,
    technical_stack TEXT,
    milestone_count INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    full_name VARCHAR(255),
    email VARCHAR(255),
    role_title VARCHAR(100),
    joined_at DATE,
    is_lead BOOLEAN,
    department VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to_id INT REFERENCES project_members(member_id),
    due_date TIMESTAMP,
    priority VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    description TEXT,
    reference_number VARCHAR(100)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_categories TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;

GRANT SELECT ON TABLE organization_categories TO analyst_user;
GRANT SELECT ON TABLE organization_profiles TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_members TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

INSERT INTO organization_categories (category_id, category_name, priority_level) VALUES (1, 'Technology', 10);
INSERT INTO organization_categories (category_id, category_name, priority_level) VALUES (2, 'Finance', 5);

INSERT INTO organization_profiles (org_id, org_name, category_id, employee_count) VALUES (101, 'Global Tech Inc', 1, 5000);
INSERT INTO organization_profiles (org_id, org_name, category_id, employee_count) VALUES (102, 'Alpha Financial', 2, 1200);

INSERT INTO projects (project_id, org_id, project_name, budget, status, project_code) VALUES (1, 101, 'Data Migration', 50000.00, 'Active', 'DM-001');
INSERT INTO projects (project_id, org_id, project_name, budget, status, project_code) VALUES (2, 102, 'Security Audit', 75000.00, 'Pending', 'SA-002');

INSERT INTO project_members (member_id, project_id, full_name, email, role_title) VALUES (1, 1, 'John Doe', 'john@globaltech.com', 'Senior Developer');
INSERT INTO project_members (member_id, project_id, full_name, email, role_title) VALUES (2, 2, 'Jane Smith', 'jane@alpha.com', 'Lead Auditor');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_id, priority, estimated_hours) VALUES (1, 1, 'Schema Design', 1, 'High', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_id, priority, estimated_hours) VALUES (2, 2, 'Firewall Check', 2, 'Critical', 20);

ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE organization_profiles ADD COLUMN country_code VARCHAR(10);
ALTER TABLE organization_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE organization_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_members ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN sprint_duration_days INT;
ALTER TABLE projects ADD COLUMN framework_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE organization_profiles ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE organization_profiles ADD COLUMN support_email VARCHAR(255);
ALTER TABLE organization_categories ADD COLUMN parent_category_id INT;
ALTER TABLE organization_categories ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hire_date DATE;
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verified_by VARCHAR(100)