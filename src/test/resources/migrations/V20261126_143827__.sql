DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_department INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_status VARCHAR(50),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employee_details (employee_id, first_name, last_name, department_id, email, hire_date, salary) VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employee_details (employee_id, first_name, last_name, department_id, email, hire_date, salary) VALUES (102, 'Bob', 'Jones', 1, 'bob@company.com', '2021-03-22', 78000.00);
INSERT INTO employee_details (employee_id, first_name, last_name, department_id, email, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 2, 'charlie@company.com', '2022-06-10', 65000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_department) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_department) VALUES (501, 'Brand Awareness', '2023-02-01', '2023-08-01', 2, 2);

INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1000, 500, 101, 'Lead Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1001, 500, 102, 'DevOps Engineer');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1002, 501, 103, 'Campaign Manager');

INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, completion_status) VALUES (9001, 500, 'Setup Server', 40, 35, 'Complete');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, completion_status) VALUES (9002, 500, 'Database Schema', 80, 75, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, completion_status) VALUES (9003, 501, 'Ad Design', 20, 20, 'Complete');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN member_id SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN lead_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_members ADD COLUMN contribution_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employee_details ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE employee_details ADD COLUMN anniversary_date DATE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_employee_id INTEGER;
ALTER TABLE project_members ADD COLUMN authorized_by_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_coverage_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;