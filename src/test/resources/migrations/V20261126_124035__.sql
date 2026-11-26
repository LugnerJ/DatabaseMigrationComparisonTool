DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(50),
    contact_email VARCHAR(255),
    notes TEXT
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    personal_email VARCHAR(255),
    emergency_contact VARCHAR(255),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    current_status VARCHAR(50),
    bank_account_number VARCHAR(100),
    social_security_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employee_details(employee_id),
    priority_level INTEGER,
    project_phase VARCHAR(50),
    client_name VARCHAR(255),
    contract_value INTEGER,
    internal_ref VARCHAR(100),
    is_billable BOOLEAN,
    estimated_hours INTEGER,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    due_date DATE,
    status VARCHAR(50),
    complexity_score INTEGER,
    is_completed BOOLEAN,
    created_by VARCHAR(100),
    updated_by VARCHAR(100),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    comments TEXT,
    milestone_id INTEGER,
    task_type VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    is_primary_lead BOOLEAN,
    start_date DATE,
    end_date DATE,
    department_assignment VARCHAR(100),
    approval_status VARCHAR(50),
    approval_date TIMESTAMP,
    approved_by VARCHAR(100),
    assignment_type VARCHAR(50),
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', CURRENT_TIMESTAMP, 500000.00, 'John Doe', TRUE, 'ENG-01', 'eng@corp.com', 'Primary Tech Dept');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', CURRENT_TIMESTAMP, 250000.00, 'Jane Smith', TRUE, 'MKT-01', 'mkt@corp.com', 'Growth Team');
INSERT INTO employee_details VALUES (101, 'Alice', 'Wonder', 1, '2020-01-15', 85000, 'Senior Engineer', 'alice@email.com', 'Bob Wonder', TRUE, 5, 'Full-time', '12345', '999-00-1111');
INSERT INTO employee_details VALUES (102, 'Charlie', 'Brown', 1, '2021-03-22', 70000, 'Junior Engineer', 'charlie@email.com', 'Sally Brown', FALSE, 2, 'Full-time', '67890', '999-00-2222');
INSERT INTO projects VALUES (500, 'AI Migration', '2023-01-01', '2023-12-31', 1, 101, 1, 'In-Progress', 'TechCorp', 1000000, 'REF-AI-01', TRUE, 2000, 'Moving to cloud');
INSERT INTO project_tasks VALUES (1001, 500, 'Setup Environment', 102, '2023-02-01', 'Done', 3, TRUE, 'Admin', 'Admin', CURRENT_TIMESTAMP, 'Initial setup', 1, 'Dev');
INSERT INTO project_tasks VALUES (1002, 500, 'Database Schema', 101, '2023-03-01', 'In-Progress', 5, FALSE, 'Admin', 'Admin', CURRENT_TIMESTAMP, 'Schema migration', 1, 'DB');
INSERT INTO project_assignments VALUES (9001, 500, 101, 'Project Lead', 500, TRUE, '2023-01-01', '2023-12-31', 'Engineering', 'Approved', CURRENT_TIMESTAMP, 'System', 'Full-time', 'None');
INSERT INTO project_assignments VALUES (9002, 500, 102, 'Backend Dev', 1000, FALSE, '2023-01-01', '2023-12-31', 'Engineering', 'Approved', CURRENT_TIMESTAMP, 'System', 'Full-time', 'None');
ALTER TABLE departments ADD COLUMN internal_tier INTEGER;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_tag VARCHAR(50);
ALTER TABLE departments RENAME COLUMN internal_tier TO department_tier;
ALTER TABLE employee_details RENAME COLUMN certification_level TO cert_level;
ALTER TABLE projects RENAME COLUMN is_confidential TO restricted_access;
ALTER TABLE project_tasks RENAME COLUMN is_billable TO billable_flag;
ALTER TABLE project_assignments RENAME COLUMN skill_tag TO expertise;
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN capacity_max INTEGER;
ALTER TABLE employee_details ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN location_site VARCHAR(100);