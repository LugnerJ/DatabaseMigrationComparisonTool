DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200),
    priority INTEGER,
    created_at TIMESTAMP
);
CREATE TABLE task_details (
    detail_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    commenter_name VARCHAR(100),
    created_on TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    assigned_on DATE
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN completed_by INTEGER;
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE task_details ADD COLUMN technical_notes TEXT;
ALTER TABLE task_details ADD COLUMN resource_requirements TEXT;
ALTER TABLE task_details ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_details ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_details TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;
GRANT SELECT ON TABLE departments TO data_analyst_user;
GRANT SELECT ON TABLE employees TO data_analyst_user;
GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE tasks TO data_analyst_user;
GRANT SELECT ON TABLE task_details TO data_analyst_user;
GRANT SELECT ON TABLE task_comments TO data_analyst_user;
GRANT SELECT ON TABLE project_assignments TO data_analyst_user;
INSERT INTO departments (dept_id, dept_name, budget, location, established_date) VALUES (1, 'Engineering', 500000.00, 'Building A', '2020-01-01');
INSERT INTO departments (dept_id, dept_name, budget, location, established_date) VALUES (2, 'Marketing', 250000.00, 'Building B', '2020-06-15');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john@example.com', '2021-02-01', 80000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane@example.com', '2021-03-15', 85000, 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, dept_id) VALUES (501, 'Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, dept_id) VALUES (502, 'Beta', '2023-02-01', '2023-11-30', 2);
INSERT INTO tasks (task_id, proj_id, title, priority, created_at) VALUES (1001, 501, 'Database Schema', 1, '2023-01-10 09:00:00');
INSERT INTO tasks (task_id, proj_id, title, priority, created_at) VALUES (1002, 501, 'API Development', 2, '2023-01-12 10:30:00');
INSERT INTO task_details (detail_id, task_id, description, estimated_hours, actual_hours) VALUES (2001, 1001, 'Setup DB', 20, 18);
INSERT INTO task_details (detail_id, task_id, description, estimated_hours, actual_hours) VALUES (2002, 1002, 'Write REST', 40, 35);
INSERT INTO task_comments (comment_id, task_id, comment_body, commenter_name, created_on) VALUES (3001, 1001, 'Approved', 'Manager', '2023-01-11 14:00:00');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, assigned_on) VALUES (4001, 101, 501, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, assigned_on) VALUES (4002, 102, 501, 'Dev', '2023-01-01');