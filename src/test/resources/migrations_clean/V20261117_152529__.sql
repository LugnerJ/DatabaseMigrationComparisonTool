DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_worker;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_date DATE,
    estimated_hours INTEGER,
    complexity_score INTEGER
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_role VARCHAR(100)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON departments TO task_worker;
GRANT SELECT ON employees TO task_worker;
GRANT SELECT ON projects TO task_worker;
GRANT SELECT ON project_tasks TO task_worker;
GRANT SELECT, UPDATE ON task_assignments TO task_worker;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000.00, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority, status) VALUES (101, 'Alpha', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority, status) VALUES (102, 'Beta', '2023-06-01', '2024-06-01', 2, 2, 'Planning');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (1, 101, 'MVP Launch', '2023-09-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_date, estimated_hours, complexity_score) VALUES (1001, 101, 'Setup DB', '2023-01-10', 20, 5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_date, estimated_hours, complexity_score) VALUES (1002, 101, 'UI Design', '2023-01-15', 40, 8);
INSERT INTO task_assignments (assignment_id, task_id, emp_id, assignment_role) VALUES (501, 1001, 1, 'Backend Developer');
INSERT INTO task_assignments (assignment_id, task_id, emp_id, assignment_role) VALUES (502, 1002, 2, 'Lead Designer');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (901, 101, 1, 'Project Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (902, 101, 2, 'Support Staff');