DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 2000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000.00, 'MKT');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id, priority_level) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1, 1);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (1, 'Design DB', '2023-02-01', 40, 35, 100);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(50);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', '2022-05-10', 75000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (104, 'Alice', 'White', 'awhite@corp.com', '2022-06-15', 78000.00, 'MKT');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id, priority_level) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 'PLANNING', 2, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id, priority_level) VALUES (3, 'Gamma', '2023-09-01', '2024-09-01', 'ACTIVE', 1, 3);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (2, 'Research', '2023-07-01', 20, 0, 0);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (3, 'Architecture', '2023-10-01', 100, 20, 10);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (1, 'Testing', '2023-11-01', 50, 0, 0);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (2, 'Budget Review', '2023-08-01', 10, 0, 0);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 101, 'Lead Dev');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 102, 'Manager');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 103, 'Support');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 104, 'Analyst');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', '2023-01-10', 65000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (106, 'Diana', 'Prince', 'dprince@corp.com', '2023-02-15', 95000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (107, 'Evan', 'Wright', 'ewright@corp.com', '2023-03-20', 70000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (108, 'Fiona', 'Gall', 'fgall@corp.com', '2023-04-25', 72000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (109, 'George', 'Hale', 'ghale@corp.com', '2023-05-30', 80000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (110, 'Hannah', 'Ives', 'hives@corp.com', '2023-06-05', 88000.00, 'MKT');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id, priority_level) VALUES (4, 'Delta', '2023-10-01', '2024-10-01', 'PLANNING', 1, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id, priority_level) VALUES (5, 'Epsilon', '2023-11-01', '2024-11-01', 'PLANNING', 2, 1);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (4, 'Planning', '2023-10-15', 30, 10, 50);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (5, 'Briefing', '2023-11-15', 20, 5, 25);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (4, 'Setup', '2023-10-30', 40, 0, 0);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (5, 'Research', '2023-11-20', 15, 0, 0);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (4, 105, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5, 106, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (4, 107, 'QA');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5, 108, 'Writer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 109, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 110, 'Manager')