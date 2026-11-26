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
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INT,
    location_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_description TEXT,
    estimated_hours INT,
    actual_hours INT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 75000.00, TRUE, 'D01', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 82000.00, TRUE, 'D02', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 68000.00, TRUE, 'D01', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (4, 'Diana', 'Evans', 'diana@company.com', '2022-07-10', 95000.00, TRUE, 'D03', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (5, 'Ethan', 'Foster', 'ethan@company.com', '2023-02-14', 60000.00, TRUE, 'D02', CURRENT_TIMESTAMP);

INSERT INTO departments VALUES (101, 'Engineering', 1, 'LOC-001');
INSERT INTO departments VALUES (102, 'Marketing', 2, 'LOC-002');
INSERT INTO departments VALUES (103, 'Data Science', 4, 'LOC-003');

INSERT INTO projects VALUES (1001, 'Cloud Migration', 500000.00, '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (1002, 'Brand Revamp', 150000.00, '2024-02-01', '2024-06-30', 'Planning', 2);
INSERT INTO projects VALUES (1003, 'AI Research', 1000000.00, '2024-03-15', '2025-03-15', 'Active', 1);

INSERT INTO project_tasks VALUES (5001, 1001, 'Architecture Review', 'Review current stack', 40, 10, '2024-02-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (5002, 1001, 'Database Migration', 'Move to Postgres', 120, 0, '2024-05-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (5003, 1002, 'Market Analysis', 'Competitor survey', 80, 80, '2024-03-01 17:00:00', TRUE);
INSERT INTO project_tasks VALUES (5004, 1003, 'Data Cleansing', 'Scrub datasets', 200, 50, '2024-09-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (5005, 1002, 'Logo Design', 'Design new vector', 60, 20, '2024-04-15 17:00:00', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_value INT;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE departments ADD COLUMN budget_center_id INT;
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN group_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN tax_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN vendor_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE employees ADD COLUMN secondary_skillset TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN current_project_id INT;
ALTER TABLE employees ADD COLUMN manager_approval_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN review_date DATE;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blockers_identified TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_efficiency NUMERIC(10, 2);