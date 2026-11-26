DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assignment_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 90000, '2020-01-15');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');

INSERT INTO projects VALUES (501, 'Database Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects VALUES (502, 'Cloud Integration', '2023-06-01', '2024-06-01', 'Planning');

INSERT INTO project_tasks VALUES (1001, 501, 'Schema Design', 101, 1, 40);
INSERT INTO project_tasks VALUES (1002, 501, 'Data Mapping', 102, 2, 80);

INSERT INTO project_assignments VALUES (9001, 101, 501, 'Lead', '2023-01-01');
INSERT INTO project_assignments VALUES (9002, 102, 501, 'Developer', '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN policy_doc_link VARCHAR(500);

ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_text TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;