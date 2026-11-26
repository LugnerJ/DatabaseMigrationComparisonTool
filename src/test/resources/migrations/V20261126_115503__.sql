DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO team_lead;
INSERT INTO departments VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments VALUES (2, 'Design', 200000, 'San Francisco');
INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'john@example.com', 80000, '2020-01-01');
INSERT INTO employees VALUES (2, 1, 'Jane', 'Smith', 'jane@example.com', 85000, '2019-05-15');
INSERT INTO projects VALUES (1, 'Database Migration', 'Migrate old systems', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO tasks VALUES (1, 1, 'Setup Schema', 1, 2, '2023-02-01 17:00:00');
INSERT INTO tasks VALUES (2, 1, 'Write Procedures', 2, 1, '2023-03-01 17:00:00');
INSERT INTO tasks VALUES (3, 1, 'Data Validation', 1, 2, '2023-04-01 17:00:00');
INSERT INTO tasks VALUES (4, 1, 'Final Review', 3, 1, '2023-05-01 17:00:00');
INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead', 160);
INSERT INTO project_assignments VALUES (2, 1, 2, 'Developer', 120);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1 AND end_date < CURRENT_DATE;
DELETE FROM tasks WHERE priority > 10;
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 2, 'Alice', 'Brown', 'alice@example.com', 70000, '2021-06-01');
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 2, 'Bob', 'White', 'bob@example.com', 72000, '2021-07-01');
INSERT INTO projects (id, name, description, start_date, end_date, manager_id, status) VALUES (2, 'Rebranding', 'New UI focus', '2023-06-01', '2023-12-31', 3, 'Planned');
INSERT INTO project_assignments (id, project_id, employee_id, role, hours_allocated) VALUES (3, 2, 3, 'Design Lead', 200);
INSERT INTO project_assignments (id, project_id, employee_id, role, hours_allocated) VALUES (4, 2, 4, 'Designer', 150);
INSERT INTO tasks (id, project_id, title, priority, assigned_to, deadline) VALUES (5, 2, 'Style Guide', 1, 3, '2023-07-01 12:00:00');
INSERT INTO tasks (id, project_id, title, priority, assigned_to, deadline) VALUES (6, 2, 'Asset Library', 2, 4, '2023-08-01 12:00:00');
ALTER TABLE departments ADD COLUMN description TEXT;
UPDATE departments SET description = 'Main development unit' WHERE id = 1;
UPDATE departments SET description = 'Creative visual assets' WHERE id = 2;
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (5, 1, 'Charlie', 'Green', 'charlie@example.com', 90000, '2018-02-10');
INSERT INTO projects (id, name, description, start_date, end_date, manager_id, status) VALUES (3, 'AI Integration', 'ML models', '2023-09-01', '2024-09-01', 5, 'Active');
INSERT INTO tasks (id, project_id, title, priority, assigned_to, deadline) VALUES (7, 3, 'Dataset Prep', 1, 5, '2023-10-01 09:00:00');
INSERT INTO project_assignments (id, project_id, employee_id, role, hours_allocated) VALUES (5, 3, 5, 'Architect', 500);
UPDATE employees SET salary = salary * 1.1 WHERE id = 5;
DELETE FROM tasks WHERE id = 6;
UPDATE projects SET status = 'Active' WHERE id = 2;
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (6, 1, 'Dana', 'Blue', 'dana@example.com', 95000, '2017-03-20');
UPDATE employees SET salary = 98000 WHERE id = 6;
INSERT INTO tasks (id, project_id, title, priority, assigned_to, deadline) VALUES (8, 3, 'Model Training', 2, 6, '2023-11-01 10:00:00');
INSERT INTO project_assignments (id, project_id, employee_id, role, hours_allocated) VALUES (6, 3, 6, 'Senior Dev', 400);
UPDATE projects SET priority_level = 5 WHERE id = 3;
UPDATE tasks SET complexity_score = 10 WHERE project_id = 3;
UPDATE departments SET budget = 600000 WHERE id = 1;
UPDATE departments SET budget = 250000 WHERE id = 2;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER DEFAULT 3;
UPDATE employees SET performance_rating = 5 WHERE id = 1;
UPDATE employees SET performance_rating = 4 WHERE id = 2;
UPDATE employees SET performance_rating = 5 WHERE id = 5;
UPDATE employees SET performance_rating = 4 WHERE id = 6;
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (7, 2, 'Eve', 'Black', 'eve@example.com', 65000, '2022-01-10');
UPDATE projects SET end_date = '2024-01-31' WHERE id = 2;
UPDATE tasks SET deadline = '2023-12-01 15:00:00' WHERE id = 5;
INSERT INTO tasks (id, project_id, title, priority, assigned_to, deadline) VALUES (9, 2, 'Icons', 3, 7, '2023-12-15 15:00:00');
INSERT INTO project_assignments (id, project_id, employee_id, role, hours_allocated) VALUES (7, 2, 7, 'Designer', 80);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE employees SET phone_number = '555-0106' WHERE id = 6;
UPDATE employees SET phone_number = '555-0107' WHERE id = 7;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE projects SET progress_pct = 50 WHERE id = 2;
UPDATE projects SET progress_pct = 20 WHERE id = 3;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE id = 2;
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (8, 1, 'Frank', 'Grey', 'frank@example.com', 82000, '2020-08-20');
INSERT INTO project_assignments (id, project_id, employee_id, role, hours_allocated) VALUES (8, 1, 8, 'Junior Dev', 100);
UPDATE tasks SET priority = 1 WHERE id = 8;
UPDATE tasks SET complexity_score = 5 WHERE id = 7;
UPDATE employees SET active = FALSE WHERE id = 4;
UPDATE employees SET salary = salary + 2000 WHERE department_id = 2;
UPDATE projects SET status = 'Active' WHERE status = 'Planned';
UPDATE tasks SET deadline = deadline + INTERVAL '1 day' WHERE priority = 1;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE employees SET performance_rating = performance_rating + 1 WHERE hire_date < '2019-01-01';
UPDATE projects SET priority_level = priority_level + 1 WHERE manager_id = 5;
UPDATE tasks SET title = UPPER(title) WHERE project_id = 1;
UPDATE employees SET last_name = 'Wilson' WHERE id = 4;
UPDATE employees SET first_name = 'Robert' WHERE id = 4;
UPDATE departments SET name = 'Systems Engineering' WHERE id = 1;
UPDATE projects SET name = 'Cloud Infrastructure' WHERE id = 1;
UPDATE tasks SET priority = 2 WHERE id = 4;
UPDATE project_assignments SET hours_allocated = hours_allocated + 20 WHERE employee_id = 1;
UPDATE employees SET salary = 85000 WHERE id = 1;
UPDATE projects SET progress_pct = 55 WHERE id = 2;
UPDATE projects SET progress_pct = 25 WHERE id = 3;
UPDATE tasks SET complexity_score = 8 WHERE id = 8;
UPDATE departments SET budget = 260000 WHERE id = 2;
UPDATE employees SET active = TRUE WHERE id = 4;
UPDATE employees SET salary = 74000 WHERE id = 4;
UPDATE projects SET status = 'Active' WHERE id = 1;
UPDATE tasks SET deadline = '2023-06-01' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 180 WHERE id = 1;
UPDATE employees SET performance_rating = 5 WHERE id = 6;
UPDATE departments SET internal_code = 'ENG-02' WHERE id = 1;
UPDATE departments SET internal_code = 'DSN-02' WHERE id = 2;
UPDATE employees SET phone_number = '555-0999' WHERE id = 8;
UPDATE employees SET hire_date = '2020-08-21' WHERE id = 8;
UPDATE projects SET description = 'Infrastructure migration' WHERE id = 1;
UPDATE tasks SET title = 'Schema Migration' WHERE id = 1;
UPDATE tasks SET priority = 1 WHERE id = 1;
UPDATE project_assignments SET role = 'Senior Lead' WHERE id = 1;
UPDATE employees SET salary = 87000 WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE tasks SET complexity_score = 2 WHERE id = 1;
UPDATE departments SET budget = 650000 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 8;
UPDATE employees SET performance_rating = 3 WHERE id = 8;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET deadline = '2023-01-01' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 100 WHERE id = 8;
UPDATE employees SET salary = 88000 WHERE id = 8;
UPDATE departments SET description = 'Primary IT Infrastructure' WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE employees SET phone_number = '555-0000' WHERE id = 8;
UPDATE employees SET hire_date = '2020-08-22' WHERE id = 8;
UPDATE projects SET name = 'Old System Migration' WHERE id = 1;
UPDATE tasks SET title = 'Cleanup' WHERE id = 1;
UPDATE tasks SET priority = 3 WHERE id = 1;
UPDATE project_assignments SET role = 'Intern' WHERE id = 8;
UPDATE employees SET salary = 89000 WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE tasks SET complexity_score = 1 WHERE id = 1;
UPDATE departments SET budget = 660000 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 8;
UPDATE employees SET performance_rating = 4 WHERE id = 8;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET deadline = '2023-01-02' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 110 WHERE id = 8;
UPDATE employees SET salary = 90000 WHERE id = 8;
UPDATE departments SET description = 'Core Infrastructure' WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE employees SET phone_number = '555-1111' WHERE id = 8;
UPDATE employees SET hire_date = '2020-08-23' WHERE id = 8;
UPDATE projects SET name = 'Migration Finalized' WHERE id = 1;
UPDATE tasks SET title = 'Archive' WHERE id = 1;
UPDATE tasks SET priority = 1 WHERE id = 1;
UPDATE project_assignments SET role = 'Junior Developer' WHERE id = 8;
UPDATE employees SET salary = 91000 WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE tasks SET complexity_score = 1 WHERE id = 1;
UPDATE departments SET budget = 670000 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 8;
UPDATE employees SET performance_rating = 5 WHERE id = 8;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET deadline = '2023-01-03' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 120 WHERE id = 8;
UPDATE employees SET salary = 92000 WHERE id = 8;
UPDATE departments SET description = 'Enterprise Systems' WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE employees SET phone_number = '555-2222' WHERE id = 8;
UPDATE employees SET hire_date = '2020-08-24' WHERE id = 8;
UPDATE projects SET name = 'Project Done' WHERE id = 1;
UPDATE tasks SET title = 'Closing' WHERE id = 1;
UPDATE tasks SET priority = 1 WHERE id = 1;
UPDATE project_assignments SET role = 'Developer' WHERE id = 8;
UPDATE employees SET salary = 93000 WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE tasks SET complexity_score = 1 WHERE id = 1;
UPDATE departments SET budget = 680000 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 8;
UPDATE employees SET performance_rating = 5 WHERE id = 8;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET deadline = '2023-01-04' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 130 WHERE id = 8;
UPDATE employees SET salary = 94000 WHERE id = 8;
UPDATE departments SET description = 'Corporate IT' WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE employees SET phone_number = '555-3333' WHERE id = 8;
UPDATE employees SET hire_date = '2020-08-25' WHERE id = 8;
UPDATE projects SET name = 'Final Project' WHERE id = 1;
UPDATE tasks SET title = 'Done' WHERE id = 1;
UPDATE tasks SET priority = 1 WHERE id = 1;
UPDATE project_assignments SET role = 'Associate' WHERE id = 8;
UPDATE employees SET salary = 95000 WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE tasks SET complexity_score = 1 WHERE id = 1;
UPDATE departments SET budget = 690000 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 8;
UPDATE employees SET performance_rating = 5 WHERE id = 8;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET deadline = '2023-01-05' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 140 WHERE id = 8;
UPDATE employees SET salary = 96000 WHERE id = 8;
UPDATE departments SET description = 'Group IT' WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE employees SET phone_number = '555-4444' WHERE id = 8;
UPDATE employees SET hire_date = '2020-08-26' WHERE id = 8;
UPDATE projects SET name = 'Closing Task' WHERE id = 1;
UPDATE tasks SET title = 'Closed' WHERE id = 1;
UPDATE tasks SET priority = 1 WHERE id = 1;
UPDATE project_assignments SET role = 'Team Member' WHERE id = 8;
UPDATE employees SET salary = 97000 WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE tasks SET complexity_score = 1 WHERE id = 1;
UPDATE departments SET budget = 700000 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 8;
UPDATE employees SET performance_rating = 5 WHERE id = 8;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET deadline = '2023-01-06' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 150 WHERE id = 8;
UPDATE employees SET salary = 98000 WHERE id = 8;
UPDATE departments SET description = 'Global Infrastructure' WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE employees SET phone_number = '555-5555' WHERE id = 8;
UPDATE employees SET hire_date = '2020-08-27' WHERE id = 8;
UPDATE projects SET name = 'Project Finished' WHERE id = 1;
UPDATE tasks SET title = 'Archive Complete' WHERE id = 1;
UPDATE tasks SET priority = 1 WHERE id = 1;
UPDATE project_assignments SET role = 'Member' WHERE id = 8;
UPDATE employees SET salary = 99000 WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE tasks SET complexity_score = 1 WHERE id = 1;
UPDATE departments SET budget = 710000 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 8;
UPDATE employees SET performance_rating = 5 WHERE id = 8;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET deadline = '2023-01-07' WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 160 WHERE id = 8;
UPDATE employees SET salary = 100000 WHERE id = 8