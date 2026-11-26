DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_branches (
    branch_id INTEGER PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    office_capacity INTEGER,
    regional_manager VARCHAR(150),
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(150),
    performance_score INTEGER,
    dept_code VARCHAR(10) UNIQUE
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_level INTEGER,
    job_title VARCHAR(100),
    years_experience INTEGER,
    is_full_time BOOLEAN,
    primary_contact_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255),
    deadline_date DATE,
    priority_level INTEGER,
    is_internal BOOLEAN,
    total_estimated_hours INTEGER,
    project_manager_id INTEGER REFERENCES employee_profiles(emp_id),
    funding_source VARCHAR(100)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(200),
    assigned_date DATE,
    is_lead BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    completion_percentage INTEGER,
    priority_code VARCHAR(5),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    expected_duration_days INTEGER,
    is_critical_path BOOLEAN,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON company_branches TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

INSERT INTO company_branches VALUES (1, 'Main Headquarters', 'New York', '2000-01-01', TRUE, 500, 'John Doe', 'hq@company.com');
INSERT INTO departments VALUES (10, 1, 'Development', 500000.00, CURRENT_TIMESTAMP, 'Jane Smith', 95, 'DEV-01');
INSERT INTO employee_profiles VALUES (100, 10, 'Alice', 'Engineer', '2020-05-15', 5, 'Senior Dev', 8, TRUE, '555-0101');
INSERT INTO projects VALUES (500, 10, 'Cloud Migration', '2025-12-31', 1, TRUE, 2000, 100, 'Internal Budget');
INSERT INTO project_tasks VALUES (900, 500, 'Database Schema Setup', 100, 'HIGH', 100, 5, TRUE, 'Initial setup complete');

ALTER TABLE company_branches ADD COLUMN classification_code VARCHAR(20);
ALTER TABLE company_branches ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_building_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(150);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;

UPDATE company_branches SET classification_code = 'CORP-A' WHERE branch_id = 1;
UPDATE departments SET operational_flag = TRUE WHERE dept_id = 10;
UPDATE employee_profiles SET personal_email = 'alice@example.com' WHERE emp_id = 100;
UPDATE projects SET project_sponsor = 'Board of Directors' WHERE project_id = 500;
UPDATE project_tasks SET sub_task_count = 10 WHERE task_id = 900;

GRANT SELECT, INSERT, UPDATE ON company_branches TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

REVOKE ALL ON company_branches FROM developer_user;
GRANT SELECT ON projects TO developer_user;