DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_role;

GRANT developer_role TO junior_dev;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000.00, '2020-01-15', 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 92000.00, '2019-05-20', 'Lead Architect');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (2, 'Alice', 'Brown', 'alice.brown@company.com', 65000.00, '2021-03-10', 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (3, 'Bob', 'Johnson', 'bob.johnson@company.com', 70000.00, '2022-07-01', 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@company.com', 75000.00, '2018-11-12', 'Financial Analyst');

INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Project Alpha', '2023-01-01', '2023-12-31', 1, 100000.00, 'Active');
INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Project Beta', '2023-02-01', '2024-02-01', 2, 75000.00, 'Active');
INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Project Gamma', '2023-03-01', '2023-09-01', 3, 50000.00, 'On Hold');
INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Project Delta', '2023-04-01', '2024-04-01', 1, 120000.00, 'Active');
INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Project Epsilon', '2023-05-01', '2023-11-01', 2, 60000.00, 'Active');

INSERT INTO project_tasks (project_id, assigned_to, title, description, deadline, estimated_hours, completed) VALUES (1, 1, 'Database Design', 'Create schema for new project', '2023-06-01 17:00:00', 40, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, title, description, deadline, estimated_hours, completed) VALUES (1, 2, 'API Implementation', 'Build core REST API endpoints', '2023-07-01 17:00:00', 80, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, title, description, deadline, estimated_hours, completed) VALUES (2, 1, 'Unit Testing', 'Write comprehensive tests', '2023-08-01 17:00:00', 20, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, title, description, deadline, estimated_hours, completed) VALUES (3, 4, 'Market Research', 'Gather user feedback', '2023-06-15 17:00:00', 30, TRUE);
INSERT INTO project_tasks (project_id, assigned_to, title, description, deadline, estimated_hours, completed) VALUES (4, 5, 'Budget Review', 'Analyze fiscal year costs', '2023-07-20 17:00:00', 25, FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_description, joined_date) VALUES (1, 1, 'Lead Developer', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, joined_date) VALUES (1, 2, 'System Architect', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, joined_date) VALUES (2, 1, 'Tester', '2023-02-10');
INSERT INTO project_assignments (project_id, employee_id, role_description, joined_date) VALUES (3, 4, 'Analyst', '2023-03-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, joined_date) VALUES (4, 5, 'Financial Lead', '2023-04-10');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET internal_code = 'PROJ-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE project_id = 2;
UPDATE projects SET internal_code = 'PROJ-003' WHERE project_id = 3;
UPDATE projects SET internal_code = 'PROJ-004' WHERE project_id = 4;
UPDATE projects SET internal_code = 'PROJ-005' WHERE project_id = 5;

UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 4;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 5;

UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_primary = FALSE WHERE assignment_id = 3;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 4;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 5;