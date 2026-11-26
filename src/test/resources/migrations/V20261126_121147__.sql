DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON projects TO junior_analyst;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 1000000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Chicago', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Austin', 750000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Legal', 'Boston', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, '2020-01-15', 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 85000.00, '2021-03-22', 1, 'Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 70000.00, '2022-06-01', 2, 'Marketer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES (4, 'David', 'Davis', 'david@company.com', 60000.00, '2023-01-10', 3, 'HR Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES (5, 'Eve', 'White', 'eve@company.com', 110000.00, '2019-09-12', 4, 'Sales Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (2, 'New Website', '2024-02-01', '2024-08-01', 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (3, 'Hiring Drive', '2024-03-01', '2024-05-01', 'Active', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (4, 'Q1 Sales', '2024-01-01', '2024-03-31', 'Completed', 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (5, 'Compliance Audit', '2024-04-01', '2024-06-01', 'Not Started', 5);

INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (1, 1, 'Architecture Review', 'Review infrastructure', 1, 40, '2024-02-15 17:00:00+00');
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (2, 1, 'Database Backup', 'Perform full export', 2, 20, '2024-02-20 17:00:00+00');
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (3, 2, 'Wireframes', 'Create UI layout', 1, 60, '2024-03-10 17:00:00+00');
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (4, 3, 'Post Job Ads', 'Publish to LinkedIn', 3, 10, '2024-03-05 17:00:00+00');
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (5, 4, 'Sales Report', 'Generate performance data', 1, 15, '2024-04-05 17:00:00+00');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (2, 2, 1, 'Database Admin');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (3, 3, 2, 'Designer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (4, 4, 3, 'Recruiter');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (5, 5, 4, 'Team Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN assignee_employee_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;

UPDATE employees SET years_of_experience = 5 WHERE employee_id = 1;
UPDATE employees SET years_of_experience = 3 WHERE employee_id = 2;
UPDATE employees SET years_of_experience = 2 WHERE employee_id = 3;
UPDATE employees SET years_of_experience = 4 WHERE employee_id = 4;
UPDATE employees SET years_of_experience = 7 WHERE employee_id = 5;

UPDATE projects SET completion_percentage = 50 WHERE project_id = 1;
UPDATE projects SET completion_percentage = 10 WHERE project_id = 2;
UPDATE projects SET completion_percentage = 80 WHERE project_id = 3;
UPDATE projects SET completion_percentage = 100 WHERE project_id = 4;
UPDATE projects SET completion_percentage = 0 WHERE project_id = 5;

UPDATE tasks SET is_flagged = FALSE WHERE task_id = 1;
UPDATE tasks SET is_flagged = TRUE WHERE task_id = 2;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 3;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 4;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SAL-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'LEG-01' WHERE department_id = 5;