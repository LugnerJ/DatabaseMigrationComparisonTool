DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_branches (
    branch_id INTEGER PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    established_date DATE,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    manager_name VARCHAR(255),
    floor_number INTEGER,
    contact_email VARCHAR(255)
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_level INTEGER,
    employment_type VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    estimated_hours INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    assigned_to_emp_id INTEGER REFERENCES employee_profiles(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    allocation_percentage NUMERIC(5, 2)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_branches TO service_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_admin;

GRANT SELECT ON company_branches TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE company_branches ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_branches ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE company_branches ADD COLUMN audit_log_active BOOLEAN DEFAULT FALSE;
ALTER TABLE company_branches ADD COLUMN secondary_contact_name VARCHAR(255);
ALTER TABLE company_branches ADD COLUMN max_occupancy INTEGER;

ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN remote_work_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;

ALTER TABLE employee_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_profiles ADD COLUMN primary_skill_set VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);

ALTER TABLE projects ADD COLUMN project_manager_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1000);

ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost_per_hour NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;

ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id_reference VARCHAR(100);

INSERT INTO company_branches VALUES (1, 'North HQ', 'New York', '2020-01-01', 5000000.00, TRUE, 'US-NE', 'HQ-001', TRUE, 'Jane Doe', 500);
INSERT INTO departments VALUES (101, 'Engineering', 1, 'John Smith', 2, 'eng@company.com', 'CC-101', NULL, TRUE, '09:00:00', '17:00:00');
INSERT INTO employee_profiles VALUES (1001, 'Alice', 'Johnson', 101, '2021-05-15', 5, 'Full-time', '1990-01-01', 'Java, SQL, Python', 'AWS Certified', 3, '555-0199');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 2000, 1, 1001, 'Budget-A', 2, 'Management Team', 'https://wiki.company.com/cloud');
INSERT INTO project_tasks VALUES (9001, 5001, 'Set up environments', '2023-02-01 17:00:00', 1001, 'In Progress', 3, 150.00, NULL, TRUE, 'Initial phase');
INSERT INTO project_assignments VALUES (8001, 5001, 1001, 'Lead Architect', 100.00, 40, 5, 5, TRUE, 'CONT-2023-01');