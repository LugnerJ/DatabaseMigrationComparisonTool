DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    founded_date DATE,
    tax_identifier TEXT UNIQUE,
    region TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code TEXT,
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    is_remote BOOLEAN,
    performance_score INT,
    emergency_contact TEXT,
    skills TEXT[],
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INT,
    budget_allocated NUMERIC(15, 2),
    lead_manager_id INT REFERENCES employees(emp_id),
    notes TEXT,
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    task_name TEXT NOT NULL,
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INT,
    completed_at TIMESTAMP,
    priority_level TEXT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name TEXT,
    assigned_date DATE,
    hours_allocated INT,
    is_primary BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;
GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO organizations VALUES (1, 'Tech Corp', 'Software', '2000-01-01', 'TX-999', 'North', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (1, 1, 'Engineering', 500000.00, 'NYC-01', NULL, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'john@techcorp.com', '2020-05-15', 85000.00, 'Developer', FALSE, 5, 'Jane Doe', ARRAY['SQL', 'Java'], CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 1, 100000.00, 1, 'Moving infra to cloud', ARRAY['AWS', 'Terraform'], CURRENT_TIMESTAMP);
INSERT INTO tasks VALUES (1, 1, 'Setup VPC', 1, '2023-02-01', 40, NULL, 'High', 'Initial network setup', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead', '2023-01-01', 160, TRUE, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE organizations ADD COLUMN ceo_name TEXT;
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE organizations ADD COLUMN headquarters_city TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_assignments ADD COLUMN phase TEXT;
ALTER TABLE project_assignments ADD COLUMN kpi_target INT;

UPDATE employees SET middle_name = 'Middle', passport_number = 'AB123456', clearance_level = 1 WHERE emp_id = 1;
UPDATE projects SET sponsor_name = 'CTO Office', cost_center = 'CC-001' WHERE proj_id = 1;
UPDATE organizations SET ceo_name = 'Alice Smith', annual_revenue = 10000000.00, headquarters_city = 'San Francisco' WHERE org_id = 1;
UPDATE departments SET internal_code = 'ENG-01', floor_number = 3 WHERE dept_id = 1;
UPDATE project_assignments SET phase = 'Initiation', kpi_target = 95 WHERE assignment_id = 1;

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, is_remote, performance_score, middle_name, passport_number, clearance_level) VALUES (2, 1, 'Jane', 'Smith', 'jane@techcorp.com', '2021-06-01', 95000.00, 'Senior Developer', TRUE, 5, 'Ann', 'XY987654', 2);
INSERT INTO projects (proj_id, org_id, project_name, start_date, status, priority, budget_allocated, lead_manager_id, sponsor_name, cost_center) VALUES (2, 1, 'Security Audit', '2023-06-01', 'Planning', 2, 50000.00, 1, 'Security Dept', 'CC-002');
INSERT INTO tasks (task_id, proj_id, task_name, assigned_to, due_date, estimated_hours, priority_level, description) VALUES (2, 2, 'IAM Review', 2, '2023-07-01', 20, 'Medium', 'Review user roles');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assigned_date, hours_allocated, phase, kpi_target) VALUES (2, 2, 2, 'Auditor', '2023-06-01', 80, 'Discovery', 90);

DELETE FROM project_assignments WHERE assignment_id IN (1, 2);
DELETE FROM tasks WHERE task_id IN (1, 2);
UPDATE projects SET lead_manager_id = NULL WHERE lead_manager_id IS NOT NULL;
DELETE FROM projects WHERE proj_id IN (1, 2);
DELETE FROM employees WHERE emp_id IN (1, 2);
DELETE FROM departments WHERE dept_id = 1;
DELETE FROM organizations WHERE org_id = 1