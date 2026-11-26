DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporting_user;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_details (
    project_id INT PRIMARY KEY REFERENCES projects(project_id),
    description TEXT,
    priority INT,
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_metadata (
    meta_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    key_name TEXT,
    key_value TEXT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name TEXT,
    status TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    deadline DATE
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;

GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_details TO reporting_user;
GRANT SELECT ON project_metadata TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN location TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INT;
ALTER TABLE project_details ADD COLUMN internal_code TEXT;
ALTER TABLE project_metadata ADD COLUMN secret_key TEXT;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;

INSERT INTO organizations VALUES (1, 'Global Tech', CURRENT_TIMESTAMP, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (1, 1, 'Engineering', 500000.00, 'New York');
INSERT INTO employees VALUES (1, 1, 'John Doe', 'john@global.com', '2020-01-01', '555-0101');
INSERT INTO projects VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2024-01-01', 50);
INSERT INTO project_details VALUES (1, 'Migrating on-prem to cloud', 1, 1, 'MIG-001');
INSERT INTO project_metadata VALUES (1, 1, 'ENV', 'PROD', 'SECRET123');
INSERT INTO project_members VALUES (1, 1, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1, 1, 'Provision Servers', 'OPEN', 1, '2023-06-01', 1);

INSERT INTO organizations VALUES (2, 'Bio Solutions', CURRENT_TIMESTAMP, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 2, 'Research', 250000.00, 'Boston');
INSERT INTO employees VALUES (2, 2, 'Jane Smith', 'jane@bio.com', '2021-05-15', '555-0202');
INSERT INTO projects VALUES (2, 2, 'Vaccine Study', '2023-03-01', '2025-03-01', 20);
INSERT INTO project_details VALUES (2, 'Developing new vaccine', 2, 2, 'BIO-099');
INSERT INTO project_metadata VALUES (2, 2, 'SEC', 'HIGH', 'X-999');
INSERT INTO project_members VALUES (2, 2, 2, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (2, 2, 'Sample Collection', 'IN-PROGRESS', 2, '2023-09-01', 2);

INSERT INTO organizations VALUES (3, 'Retail Hub', CURRENT_TIMESTAMP, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 3, 'Sales', 100000.00, 'Chicago');
INSERT INTO employees VALUES (3, 3, 'Mike Ross', 'mike@retail.com', '2022-10-10', '555-0303');
INSERT INTO projects VALUES (3, 3, 'CRM Upgrade', '2023-06-01', '2023-12-31', 10);
INSERT INTO project_details VALUES (3, 'Upgrade legacy CRM', 3, 3, 'CRM-444');
INSERT INTO project_metadata VALUES (3, 3, 'AUTH', 'OAUTH', 'PASS-999');
INSERT INTO project_members VALUES (3, 3, 3, 'Analyst', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (3, 3, 'User Training', 'PLANNED', 3, '2023-11-01', 3);

INSERT INTO organizations VALUES (4, 'Logistics Corp', CURRENT_TIMESTAMP, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 4, 'Shipping', 750000.00, 'Seattle');
INSERT INTO employees VALUES (4, 4, 'Sarah Connor', 'sarah@log.com', '2019-02-20', '555-0404');
INSERT INTO projects VALUES (4, 4, 'Fleet Update', '2023-08-01', '2024-08-01', 5);
INSERT INTO project_details VALUES (4, 'Modernize fleet', 4, 4, 'LOG-777');
INSERT INTO project_metadata VALUES (4, 4, 'REGION', 'WEST', 'KEY-777');
INSERT INTO project_members VALUES (4, 4, 4, 'Ops', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (4, 4, 'Truck Inspection', 'BACKLOG', 4, '2023-12-01', 4);

INSERT INTO organizations VALUES (5, 'Fin Corp', CURRENT_TIMESTAMP, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 5, 'Audit', 300000.00, 'London');
INSERT INTO employees VALUES (5, 5, 'Bob Builder', 'bob@fin.com', '2023-01-01', '555-0505');
INSERT INTO projects VALUES (5, 5, 'Q4 Audit', '2023-09-01', '2023-12-31', 60);
INSERT INTO project_details VALUES (5, 'Annual financial audit', 5, 5, 'AUD-111');
INSERT INTO project_metadata VALUES (5, 5, 'YEAR', '2023', 'YEAR-2023');
INSERT INTO project_members VALUES (5, 5, 5, 'Auditor', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (5, 5, 'Data Reconciliation', 'OPEN', 5, '2023-11-15', 5)