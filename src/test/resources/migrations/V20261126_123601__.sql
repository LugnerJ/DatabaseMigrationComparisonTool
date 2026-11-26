DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    deadline DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_name VARCHAR(50),
    hours_logged INTEGER DEFAULT 0
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 80000.00, '2021-03-22', 'UI Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (501, 'Migration Project', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, estimated_hours) VALUES (1001, 501, 'Database Schema Design', 101, 'IN_PROGRESS', '2023-06-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, estimated_hours) VALUES (1002, 501, 'UI Mockups', 102, 'OPEN', '2023-06-15', 30);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name, hours_logged) VALUES (5001, 101, 1001, 'Lead', 10);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name, hours_logged) VALUES (5002, 102, 1002, 'Designer', 5);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_note TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, audit_note) VALUES (3, 'HR', 'Building C', 100000.00, 'HR001', 'Initial setup');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, audit_note) VALUES (4, 'Marketing', 'Building D', 300000.00, 'MK001', 'Initial setup');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title, phone_number, address) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 60000.00, '2022-05-10', 'HR Manager', '555-0101', '123 HR Lane');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title, phone_number, address) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, 75000.00, '2022-06-20', 'Marketing Lead', '555-0102', '456 Market St');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_limit, category) VALUES (502, 'Brand Refresh', '2023-07-01', '2023-10-01', 2, 104, 50000.00, 'Internal');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_limit, category) VALUES (503, 'Hiring Blitz', '2023-08-01', '2023-12-01', 3, 103, 20000.00, 'Operations');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, estimated_hours, priority_score, complexity_level) VALUES (1003, 502, 'Logo Design', 102, 'OPEN', '2023-07-15', 50, 8, 'HIGH');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, estimated_hours, priority_score, complexity_level) VALUES (1004, 503, 'Resume Screening', 103, 'OPEN', '2023-08-15', 100, 5, 'MEDIUM');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name, hours_logged, start_assignment, end_assignment) VALUES (5003, 102, 1003, 'Designer', 0, '2023-07-01', '2023-07-15');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name, hours_logged, start_assignment, end_assignment) VALUES (5004, 103, 1004, 'Coordinator', 0, '2023-08-01', '2023-08-15');

ALTER TABLE departments RENAME COLUMN audit_note TO remarks;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_no;
ALTER TABLE projects RENAME COLUMN budget_limit TO spending_cap;
ALTER TABLE project_tasks RENAME COLUMN complexity_level TO difficulty;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_role;

COMMENT ON TABLE departments IS 'Stores organizational structure info';
COMMENT ON TABLE employees IS 'Contains all staff personal and job data';
COMMENT ON TABLE projects IS 'List of all ongoing and finished projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks within project scope';
COMMENT ON TABLE project_assignments IS 'Links employees to specific tasks';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_user;
GRANT SELECT ON departments, employees, projects, project_tasks TO developer_user;
GRANT INSERT, UPDATE ON project_assignments TO developer_user;

CREATE VIEW active_tasks AS SELECT t.* FROM project_tasks t WHERE t.status != 'COMPLETED';
CREATE VIEW emp_salary_info AS SELECT e.first_name, e.last_name, e.salary, d.dept_name FROM employees e JOIN departments d ON e.dept_id = d.dept_id;