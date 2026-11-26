DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 200000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (5, 'Research', 'Building E', 750000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, 'Junior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, 'Marketing Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (104, 'Diana', 'Evans', 'diana@company.com', 3, 'HR Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (105, 'Edward', 'Frank', 'edward@company.com', 4, 'Sales Associate');

INSERT INTO projects (project_id, project_name, start_date, end_date, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Moving on-prem to cloud');
INSERT INTO projects (project_id, project_name, start_date, end_date, description) VALUES (2, 'New Web Portal', '2023-03-01', '2023-09-01', 'Revamp corporate website');
INSERT INTO projects (project_id, project_name, start_date, end_date, description) VALUES (3, 'Global Sales Campaign', '2023-05-01', '2023-10-01', 'Q3 marketing push');

INSERT INTO tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (1, 1, 'Architecture Design', 'Complete', 40);
INSERT INTO tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (2, 1, 'Database Schema', 'In Progress', 80);
INSERT INTO tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (3, 2, 'UX Prototype', 'Pending', 60);
INSERT INTO tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (4, 3, 'Market Analysis', 'In Progress', 20);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (2, 102, 1, 'Junior Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (3, 103, 2, 'Creative Director');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (4, 105, 3, 'Sales Lead');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN requirements_document_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;

UPDATE departments SET internal_code = 'ENG-01', region = 'North' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01', region = 'North' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-01', region = 'South' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SAL-01', region = 'East' WHERE department_id = 4;
UPDATE departments SET internal_code = 'RES-01', region = 'West' WHERE department_id = 5;

UPDATE projects SET category = 'IT' WHERE project_id = 1;
UPDATE projects SET category = 'Design' WHERE project_id = 2;
UPDATE projects SET category = 'Marketing' WHERE project_id = 3;

UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 3;
UPDATE tasks SET complexity_score = 2 WHERE task_id = 4;

UPDATE project_assignments SET feedback_score = 10 WHERE assignment_id = 1;
UPDATE project_assignments SET feedback_score = 9 WHERE assignment_id = 2;
UPDATE project_assignments SET feedback_score = 8 WHERE assignment_id = 3;
UPDATE project_assignments SET feedback_score = 9 WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated_weekly INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;

ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;

UPDATE tasks SET is_milestone = TRUE WHERE task_id = 1;
UPDATE tasks SET is_milestone = FALSE WHERE task_id = 2;
UPDATE tasks SET is_milestone = FALSE WHERE task_id = 3;
UPDATE tasks SET is_milestone = FALSE WHERE task_id = 4;

UPDATE project_assignments SET remote_access_granted = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET remote_access_granted = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET remote_access_granted = FALSE WHERE assignment_id = 3;
UPDATE project_assignments SET remote_access_granted = FALSE WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN contractual_rate_per_hour NUMERIC(10, 2);

ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;
ALTER TABLE tasks ADD COLUMN subtasks_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (106, 'Frank', 'Geller', 'frank@company.com', 5, 'Scientist');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (107, 'Grace', 'Hill', 'grace@company.com', 5, 'Researcher');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (108, 'Henry', 'Irving', 'henry@company.com', 2, 'Marketing Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (109, 'Ivy', 'Jones', 'ivy@company.com', 1, 'System Admin');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title) VALUES (110, 'Jack', 'King', 'jack@company.com', 4, 'Sales Representative');