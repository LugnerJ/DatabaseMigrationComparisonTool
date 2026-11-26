DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS john_doe;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    completed_hours INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    deadline DATE,
    assigned_to INTEGER REFERENCES employee_details(emp_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER john_doe WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO john_doe;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE(completed_hours) ON project_tasks TO developer_role;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC-01', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'HR', 'NYC-02', 1000000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES (101, 'John', 'Doe', 'john@company.com', 1, '2020-01-15', 5);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, '2021-03-22', 4);

INSERT INTO projects (project_id, project_name, start_date, status, manager_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', 'Active', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id, priority_level) VALUES (2, 'Security Audit', '2023-06-01', 'Planning', 101, 2);

INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 101, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 102, 'Developer');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, is_urgent, deadline, assigned_to) VALUES (1, 'Refactor API', 40, 10, TRUE, '2023-12-31', 102);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, is_urgent, deadline, assigned_to) VALUES (1, 'Database Schema update', 20, 0, FALSE, '2023-12-15', 101);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12,2);
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN severity_index INTEGER;
ALTER TABLE employee_details ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN vacation_days_used INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_details ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);