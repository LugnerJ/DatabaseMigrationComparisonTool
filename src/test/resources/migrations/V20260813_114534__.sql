DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    content TEXT,
    commenter_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('IT', 400000.00, 'Paris');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 90000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 85000, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, '2019-11-01');

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Marketing Overhaul', '2023-06-01', '2024-06-01', 3, 'Planning');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Backup', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Social Media Campaign', 1, 100);

INSERT INTO task_comments (task_id, content, commenter_id) VALUES (1, 'VPC configuration started', 1);
INSERT INTO task_comments (task_id, content, commenter_id) VALUES (1, 'Need more permissions', 2);
INSERT INTO task_comments (task_id, content, commenter_id) VALUES (2, 'Backup scheduled for tonight', 1);

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'DevOps Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET middle_name = 'Ann' WHERE id = 1;
UPDATE projects SET priority_level = 'High' WHERE id = 1;
UPDATE tasks SET due_date = '2023-12-01' WHERE id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 200000.00, 'Sydney', 'FIN-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, middle_name) VALUES (3, 'David', 'Wilson', 'david@company.com', 80000, '2022-05-10', 'Lee');
INSERT INTO projects (name, start_date, end_date, manager_id, status, priority_level) VALUES ('Global Expansion', '2024-01-01', '2025-01-01', 1, 'Planning', 'Critical');
INSERT INTO tasks (project_id, title, priority, assigned_to, due_date) VALUES (2, 'Market Analysis', 1, 3, '2023-09-01');
INSERT INTO task_comments (task_id, content, commenter_id) VALUES (3, 'Research in progress', 3);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE projects SET description = 'Moving legacy apps to AWS' WHERE id = 1;
UPDATE tasks SET description = 'Configure virtual private cloud' WHERE id = 1;
UPDATE departments SET head_of_department = 1 WHERE id = 1;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Legal', 150000.00, 'New York', 'LEG-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Eve', 'Davis', 'eve@company.com', 95000, '2018-07-20');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Compliance Review', '2023-08-01', '2023-10-01', 4, 'Active');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Review Contracts', 1, 4);
INSERT INTO task_comments (task_id, content, commenter_id) VALUES (4, 'Need document signatures', 4);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 3, 'Compliance Officer');

ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;

UPDATE employees SET country = 'USA' WHERE id = 1;
UPDATE departments SET parent_dept_id = 1 WHERE id = 5;
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE tasks SET completion_percentage = 50 WHERE id = 1;
UPDATE task_comments SET is_private = TRUE WHERE id = 1;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('R&D', 1000000.00, 'Boston', 'RND-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, country) VALUES (6, 'Frank', 'Miller', 'frank@company.com', 120000, '2015-02-10', 'USA');
INSERT INTO projects (name, start_date, end_date, manager_id, status, budget_estimate) VALUES ('AI Prototype', '2023-09-01', '2024-09-01', 5, 'Active', 500000.00);
INSERT INTO tasks (project_id, title, priority, assigned_to, completion_percentage) VALUES (4, 'Training Model', 1, 5, 10);
INSERT INTO task_comments (task_id, content, commenter_id, is_private) VALUES (5, 'Setting up compute nodes', 5, FALSE);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (5, 4, 'Lead Researcher');

ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN progress_notes TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);

UPDATE employees SET manager_id = 1 WHERE id = 2;
UPDATE departments SET foundation_date = '2000-01-01' WHERE id = 1;
UPDATE projects SET progress_notes = 'Initial phase complete' WHERE id = 1;
UPDATE tasks SET tags = 'Infrastructure,AWS' WHERE id = 1;
UPDATE task_comments SET severity_level = 'Low' WHERE id = 1;

INSERT INTO departments (name, budget, location, internal_code, foundation_date) VALUES ('Operations', 400000.00, 'Seattle', 'OPS-01', '2005-05-05');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, country, manager_id) VALUES (7, 'Grace', 'Wilson', 'grace@company.com', 70000, '2023-01-10', 'USA', 1);
INSERT INTO projects (name, start_date, end_date, manager_id, status, budget_estimate, progress_notes) VALUES ('Office Expansion', '2023-11-01', '2024-11-01', 6, 'Planning', 200000.00, 'Sourcing materials');
INSERT INTO tasks (project_id, title, priority, assigned_to, completion_percentage, tags) VALUES (5, 'Find Locations', 2, 6, 0, 'Logistics');
INSERT INTO task_comments (task_id, content, commenter_id, is_private, severity_level) VALUES (6, 'Looking at 3 potential sites', 6, FALSE, 'Medium');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (6, 5, 'Coordinator')