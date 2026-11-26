DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(50),
    assigned_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_event VARCHAR(255),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_user VARCHAR(100)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 72000, 1, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', '2019-11-05', 65000, 2, 'Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, priority_level) VALUES (501, 'Migration Alpha', '2024-01-01', '2024-06-01', 'Active', 50000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, priority_level) VALUES (502, 'Global Launch', '2024-02-01', '2024-12-31', 'Planning', 150000, 2);

INSERT INTO project_members (member_id, project_id, emp_id, role_in_project, assigned_date) VALUES (1, 501, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members (member_id, project_id, emp_id, role_in_project, assigned_date) VALUES (2, 501, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_members (member_id, project_id, emp_id, role_in_project, assigned_date) VALUES (3, 502, 103, 'Analyst', CURRENT_TIMESTAMP);

INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, due_date, assigned_to) VALUES (1001, 501, 'Define Schema', TRUE, '2024-02-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, due_date, assigned_to) VALUES (1002, 501, 'Setup Database', FALSE, '2024-03-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, due_date, assigned_to) VALUES (1003, 502, 'Market Research', FALSE, '2024-04-01', 103);

INSERT INTO audit_logs (log_event, event_user) VALUES ('Initialized Departments', 'admin');
INSERT INTO audit_logs (log_event, event_user) VALUES ('Initialized Employees', 'admin');
INSERT INTO audit_logs (log_event, event_user) VALUES ('Initialized Projects', 'admin');
INSERT INTO audit_logs (log_event, event_user) VALUES ('Initialized Members', 'admin');
INSERT INTO audit_logs (log_event, event_user) VALUES ('Initialized Tasks', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN affected_table VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewed_by INTEGER;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);