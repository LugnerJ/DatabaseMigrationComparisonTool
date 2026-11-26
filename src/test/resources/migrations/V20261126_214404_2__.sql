DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_entry_user;

CREATE ROLE analyst_role;
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER
);

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT INSERT, UPDATE, SELECT ON projects TO data_entry_user;
GRANT INSERT, UPDATE, SELECT ON project_tasks TO data_entry_user;
GRANT INSERT, UPDATE, SELECT ON project_assignments TO data_entry_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (dept_id, name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000, 'ENG-001');
INSERT INTO departments (dept_id, name, location, budget, internal_code) VALUES (2, 'Marketing', 'Building B', 250000, 'MKT-002');
INSERT INTO departments (dept_id, name, location, budget, internal_code) VALUES (3, 'HR', 'Building C', 100000, 'HR-003');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active, phone_number) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, TRUE, '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active, phone_number) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, TRUE, '555-0102');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active, phone_number) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 78000, TRUE, '555-0103');

INSERT INTO projects (project_id, title, start_date, end_date, manager_id, status, priority_level, budget_estimate, department_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active', 1, 150000, 1);
INSERT INTO projects (project_id, title, start_date, end_date, manager_id, status, priority_level, budget_estimate, department_id) VALUES (2, 'New Website', '2023-06-01', '2024-06-01', 102, 'Planning', 2, 75000, 2);

INSERT INTO project_milestones (milestone_id, project_id, name, due_date, is_completed, complexity_score) VALUES (1, 1, 'Environment Setup', '2023-03-01', TRUE, 5);
INSERT INTO project_milestones (milestone_id, project_id, name, due_date, is_completed, complexity_score) VALUES (2, 1, 'Data Transfer', '2023-09-01', FALSE, 8);
INSERT INTO project_milestones (milestone_id, project_id, name, due_date, is_completed, complexity_score) VALUES (3, 2, 'Design Phase', '2023-08-01', FALSE, 3);

INSERT INTO project_tasks (task_id, project_id, description, assigned_to, priority, estimated_hours, deadline, last_modified) VALUES (501, 1, 'Configure VPC', 101, 1, 40, '2023-02-15 17:00:00', CURRENT_TIMESTAMP);
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, priority, estimated_hours, deadline, last_modified) VALUES (502, 1, 'Setup Database', 102, 1, 80, '2023-03-01 17:00:00', CURRENT_TIMESTAMP);
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, priority, estimated_hours, deadline, last_modified) VALUES (503, 2, 'Wireframes', 103, 2, 20, '2023-07-15 17:00:00', CURRENT_TIMESTAMP);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (901, 1, 101, 'Lead', 100, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (902, 1, 102, 'Architect', 50, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (903, 2, 103, 'Designer', 100, '2023-06-01', '2024-06-01');

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN status_update TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN capacity_plan VARCHAR(255);