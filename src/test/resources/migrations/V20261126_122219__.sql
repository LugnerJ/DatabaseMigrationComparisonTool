DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(10),
    message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_user VARCHAR(50)
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE employee_details TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE system_logs TO app_user_admin;

GRANT SELECT ON TABLE departments TO app_user_read;
GRANT SELECT ON TABLE employee_details TO app_user_read;
GRANT SELECT ON TABLE projects TO app_user_read;
GRANT SELECT ON TABLE project_members TO app_user_read;
GRANT SELECT ON TABLE project_tasks TO app_user_read;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building A', 100000);

INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 'Tech Lead');
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Alice', 'Brown', 'alice.b@corp.com', '2019-11-05', 70000, 'Marketing Specialist');

INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (5001, 'Cloud Migration', '2023-01-01', 102, 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (5002, 'Q4 Campaign', '2023-06-01', 103, 'Pending', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (9001, 5001, 'Setup Kubernetes Cluster', 101, '2023-12-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (9002, 5001, 'Database Refactor', 102, '2023-12-15', 80);

INSERT INTO system_logs (log_level, message, actor_user) VALUES ('INFO', 'Created Departments table', 'migration_script');
INSERT INTO system_logs (log_level, message, actor_user) VALUES ('INFO', 'Created Employees table', 'migration_script');
INSERT INTO system_logs (log_level, message, actor_user) VALUES ('INFO', 'Initialized Project structures', 'migration_script');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE system_logs ADD COLUMN error_code INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cost_center INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(36);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(64);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE system_logs ADD COLUMN node_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employee_details ADD COLUMN office_seat_number VARCHAR(10);