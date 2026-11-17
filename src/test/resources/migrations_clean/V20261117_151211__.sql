DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    assigned_dept INTEGER REFERENCES departments(dept_id),
    total_estimated_hours INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    status_code VARCHAR(50),
    severity_rank INTEGER,
    completion_percentage INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employee_details (emp_id, full_name, email, hire_date, salary, dept_id, access_level) VALUES (101, 'Alice Smith', 'alice@company.com', '2020-01-15', 85000, 1, 5);
INSERT INTO employee_details (emp_id, full_name, email, hire_date, salary, dept_id, access_level) VALUES (102, 'Bob Johnson', 'bob@company.com', '2021-03-22', 72000, 1, 3);
INSERT INTO employee_details (emp_id, full_name, email, hire_date, salary, dept_id, access_level) VALUES (103, 'Charlie Brown', 'charlie@company.com', '2019-07-10', 65000, 2, 2);

INSERT INTO projects (project_id, project_name, start_date, deadline, priority_level, assigned_dept) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, priority_level, assigned_dept) VALUES (2, 'Q4 Campaign', '2023-09-01', '2023-11-30', 2, 2);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, status_code, severity_rank, completion_percentage) VALUES (5001, 1, 'Schema Design', '2023-02-01', 'COMPLETED', 1, 100);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, status_code, severity_rank, completion_percentage) VALUES (5002, 1, 'Data Migration', '2023-05-01', 'IN_PROGRESS', 1, 45);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, status_code, severity_rank, completion_percentage) VALUES (5003, 2, 'Content Strategy', '2023-09-15', 'PENDING', 2, 0);

ALTER TABLE employee_details ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN skills_summary TEXT;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN architecture_document_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN;
ALTER TABLE projects ADD COLUMN tech_stack_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_description TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_worker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_complexity_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;