DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 88000);
INSERT INTO projects (project_id, title, manager_id, status) VALUES (500, 'Cloud Migration', 101, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1001, 500, 102, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1002, 500, 102, 'Backup Implementation', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1003, 500, 101, 'API Security Review', 1, 30);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1004, 500, 101, 'Network Configuration', 3, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1005, 500, 102, 'Load Testing', 2, 50);

ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(1);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);

UPDATE employees SET office_number = 101 WHERE emp_id = 101;
UPDATE employees SET office_number = 102 WHERE emp_id = 102;
UPDATE projects SET budget_allocated = 100000.00 WHERE project_id = 500;
UPDATE project_tasks SET description = 'Detailed schema for the new microservices' WHERE task_id = 1001;
UPDATE project_tasks SET description = 'Set up redundant backups' WHERE task_id = 1002;
UPDATE project_tasks SET description = 'Conduct auth audit' WHERE task_id = 1003;
UPDATE project_tasks SET description = 'Configure VPC and routes' WHERE task_id = 1004;
UPDATE project_tasks SET description = 'Test system under high load' WHERE task_id = 1005;

ALTER TABLE departments ADD COLUMN site_location VARCHAR(200);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);

UPDATE departments SET site_location = 'Building A' WHERE dept_id = 1;
UPDATE departments SET site_location = 'Building B' WHERE dept_id = 2;
UPDATE employees SET emergency_contact_name = 'Jane Smith', emergency_contact_phone = '555-0101' WHERE emp_id = 101;
UPDATE employees SET emergency_contact_name = 'Mary Jones', emergency_contact_phone = '555-0102' WHERE emp_id = 102;
UPDATE projects SET client_name = 'Global Corp', region = 'EMEA' WHERE project_id = 500;
UPDATE project_members SET contract_type = 'Full-time' WHERE project_id = 500;

ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);

UPDATE project_tasks SET review_status = 'Pending' WHERE task_id <= 1005;
UPDATE employees SET passport_number = 'AB123456' WHERE emp_id = 101;
UPDATE employees SET passport_number = 'XY987654' WHERE emp_id = 102;
UPDATE projects SET complexity_level = 5 WHERE project_id = 500;
UPDATE departments SET division_code = 'DIV-01' WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_phone_extension INTEGER;
ALTER TABLE departments ADD COLUMN budget_owner_id INTEGER;

UPDATE projects SET kpi_metric_name = 'Uptime', kpi_target_value = 99.99 WHERE project_id = 500;
UPDATE departments SET internal_phone_extension = 5001 WHERE dept_id = 1;
UPDATE departments SET internal_phone_extension = 5002 WHERE dept_id = 2;
UPDATE project_tasks SET feedback_score = 10 WHERE task_id = 1001;

ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN secondary_assigned_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_deadline TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;

UPDATE projects SET risk_assessment_score = 2 WHERE project_id = 500;
UPDATE departments SET cost_center_id = 9001 WHERE dept_id = 1;
UPDATE departments SET cost_center_id = 9002 WHERE dept_id = 2;
UPDATE employees SET preferred_language = 'English' WHERE emp_id = 101;
UPDATE employees SET preferred_language = 'Spanish' WHERE emp_id = 102;