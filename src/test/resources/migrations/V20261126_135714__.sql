DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INT,
    due_date TIMESTAMP
);

CREATE TABLE work_logs (
    log_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON work_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'HR', 'Building B', 200000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Sales', 'Building C', 350000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Bob', 'Brown', 'bob.brown@company.com', 2, '2019-11-10', 60000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 102, 'Ongoing');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 102, 'Planning');

INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (501, 1, 'Database Schema Design', 1, '2023-08-01 17:00:00');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (502, 1, 'API Documentation', 2, '2023-09-01 17:00:00');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (503, 2, 'Market Research', 1, '2023-10-01 17:00:00');

INSERT INTO work_logs (log_id, task_id, emp_id, hours_worked, log_date) VALUES (1, 501, 101, 8.0, '2023-07-20');
INSERT INTO work_logs (log_id, task_id, emp_id, hours_worked, log_date) VALUES (2, 501, 101, 7.5, '2023-07-21');
INSERT INTO work_logs (log_id, task_id, emp_id, hours_worked, log_date) VALUES (3, 502, 102, 4.0, '2023-07-22');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (1, 1, 101, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2, 1, 102, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (3, 2, 103, 'Analyst');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN comment_text TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN verified_by_manager BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE work_logs ADD COLUMN location_tracked VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN github_repo_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INT;
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE work_logs ADD COLUMN device_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN assigned_hours_budget NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN secondary_department_id INT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deadline_extension_date DATE;
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE work_logs ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);