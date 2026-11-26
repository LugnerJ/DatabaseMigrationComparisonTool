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
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER,
    internal_code VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    category VARCHAR(50),
    tags TEXT[],
    revision_count INTEGER DEFAULT 0,
    quality_score INTEGER,
    notes TEXT,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 82000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-11-10', 95000.00);
INSERT INTO departments (dept_name, location, manager_id) VALUES ('Engineering', 'Building A', 3);
INSERT INTO departments (dept_name, location, manager_id) VALUES ('Marketing', 'Building B', 1);
INSERT INTO projects (project_name, budget, start_date, status, dept_id, priority_level) VALUES ('Cloud Migration', 500000.00, '2023-01-01', 'In Progress', 1, 1);
INSERT INTO projects (project_name, budget, start_date, status, dept_id, priority_level) VALUES ('Brand Refresh', 150000.00, '2023-02-15', 'Planning', 2, 2);
INSERT INTO project_members (project_id, employee_id, role, assignment_date) VALUES (1, 3, 'Lead', '2023-01-02');
INSERT INTO project_members (project_id, employee_id, role, assignment_date) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, priority, category) VALUES (1, 'Setup environment', 2, '2023-01-20', 40, 'High', 'Infrastructure');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, priority, category) VALUES (1, 'Database Schema', 2, '2023-02-01', 80, 'High', 'Backend');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, priority, category) VALUES (1, 'Security Review', 3, '2023-02-15', 20, 'Medium', 'Security');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, priority, category) VALUES (2, 'Design Moodboard', 1, '2023-03-01', 30, 'Medium', 'Design');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, priority, category) VALUES (2, 'Social Media Campaign', 1, '2023-03-15', 50, 'Low', 'Marketing');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE projects SET version_number = 2 WHERE project_id = 1;
UPDATE project_tasks SET impact_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET impact_score = 9 WHERE task_id = 2;
UPDATE project_tasks SET impact_score = 8 WHERE task_id = 3;
UPDATE departments SET budget_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET budget_code = 'MKT-001' WHERE dept_id = 2;
UPDATE project_members SET hours_allocated = 160 WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 120 WHERE member_id = 2;