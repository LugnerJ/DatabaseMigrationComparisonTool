DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    affected_id INT,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT ON projects TO service_user_alpha;
GRANT SELECT, INSERT ON audit_logs TO service_user_alpha;

GRANT SELECT, UPDATE ON tasks TO service_user_beta;
GRANT SELECT ON project_members TO service_user_beta;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);

ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN description TEXT;

ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_office VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

ALTER TABLE tasks ADD COLUMN effort_estimate_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocking_task_id INT;
ALTER TABLE tasks ADD COLUMN complexity_level INT;

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'HR', 150000.00, 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO projects (proj_id, proj_name, priority) VALUES (1001, 'Migration V2', 1);
INSERT INTO tasks (task_id, proj_id, title, status) VALUES (5001, 1001, 'Schema Design', 'In Progress');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE audit_logs ALTER COLUMN event_type SET DEFAULT 'Generic';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

UPDATE employees SET salary = 75000 WHERE emp_id = 101;
UPDATE projects SET is_completed = FALSE WHERE proj_id = 1001;
UPDATE tasks SET status = 'Completed' WHERE task_id = 5001;
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;

INSERT INTO audit_logs (event_type, table_name, affected_id, performed_by) VALUES ('UPDATE', 'employees', 101, 'admin');
INSERT INTO audit_logs (event_type, table_name, affected_id, performed_by) VALUES ('INSERT', 'projects', 1001, 'admin');

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN proj_name TO project_title;
ALTER TABLE departments RENAME COLUMN internal_code TO department_code;
ALTER TABLE tasks RENAME COLUMN complexity_level TO difficulty_score;
ALTER TABLE audit_logs RENAME COLUMN event_type TO action_name;

ALTER TABLE employees ALTER COLUMN middle_initial TYPE VARCHAR(10);
ALTER TABLE projects ALTER COLUMN project_title TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN department_code TYPE VARCHAR(20);
ALTER TABLE tasks ALTER COLUMN difficulty_score TYPE NUMERIC(3, 1);
ALTER TABLE audit_logs ALTER COLUMN action_name TYPE VARCHAR(150);

DELETE FROM audit_logs WHERE affected_id < 0;
DELETE FROM tasks WHERE status = 'Archived';
DELETE FROM employees WHERE emp_id > 9999;
DELETE FROM projects WHERE priority > 10;
DELETE FROM departments WHERE dept_id > 100;

COMMIT;