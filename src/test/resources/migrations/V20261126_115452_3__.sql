DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    role_description VARCHAR(255)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50),
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON roles TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO roles (role_id, role_name, role_description) VALUES (1, 'Manager', 'Oversees projects');
INSERT INTO roles (role_id, role_name, role_description) VALUES (2, 'Developer', 'Writes code');
INSERT INTO roles (role_id, role_name, role_description) VALUES (3, 'Analyst', 'Analyzes data');

INSERT INTO departments (dept_id, dept_name, location) VALUES (10, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (20, 'Data Science', 'Building B');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 10, 1, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 20, 3, '2021-05-20');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 50000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget) VALUES (501, 'Data Warehouse', '2023-03-01', '2024-03-01', 75000.00);

INSERT INTO project_members (member_id, project_id, emp_id, assignment_date) VALUES (1, 500, 101, '2023-01-05');
INSERT INTO project_members (member_id, project_id, emp_id, assignment_date) VALUES (2, 501, 102, '2023-03-05');

INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, deadline) VALUES (1001, 500, 'Design Phase', 'Completed', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, deadline) VALUES (1002, 500, 'Dev Environment', 'In Progress', 2, '2023-06-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, deadline) VALUES (1003, 501, 'Data Cleansing', 'Pending', 1, '2023-09-01 17:00:00');

INSERT INTO audit_logs (event_type, user_name, details) VALUES ('INITIALIZATION', 'admin', 'Schema created successfully');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE roles ADD COLUMN seniority_level INTEGER;
ALTER TABLE project_members ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE roles ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE audit_logs ADD COLUMN process_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE roles ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE roles ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN current_office_floor INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE roles ADD COLUMN description_short VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;