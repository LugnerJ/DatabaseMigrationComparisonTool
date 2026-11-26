DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Chicago', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', '2021-03-22', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', '2019-11-05', 75000, 2);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Database Migration', '2023-01-01', '2023-06-30', 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Cloud Infra', '2023-02-01', '2023-12-31', 'Planning', 2);

INSERT INTO project_members (project_id, emp_id, role, assigned_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, emp_id, role, assigned_date) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_members (project_id, emp_id, role, assigned_date) VALUES (2, 2, 'Lead', '2023-02-01');

INSERT INTO project_tasks (project_id, task_description, priority, is_completed, deadline) VALUES (1, 'Schema Design', 1, TRUE, '2023-02-15 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, is_completed, deadline) VALUES (1, 'Data Migration', 2, FALSE, '2023-05-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, is_completed, deadline) VALUES (2, 'Networking Config', 1, FALSE, '2023-04-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, is_completed, deadline) VALUES (2, 'Storage Setup', 3, FALSE, '2023-06-01 17:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN salary TO annual_salary;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE tasks RENAME COLUMN task_description TO summary;
ALTER TABLE tasks RENAME COLUMN deadline TO due_date;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE staff ADD COLUMN job_title VARCHAR(50);
ALTER TABLE staff ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE staff ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE staff ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN modified_by VARCHAR(50);
ALTER TABLE staff ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE staff ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN approval_manager VARCHAR(100);
ALTER TABLE staff ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE staff ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN completed_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN resource_assigned VARCHAR(50);
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE staff ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE staff ADD COLUMN entry_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN payment_terms VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;