DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (department_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (department_name, office_location) VALUES ('Sales', 'Building B');
INSERT INTO departments (department_name, office_location) VALUES ('Marketing', 'Building C');
INSERT INTO departments (department_name, office_location) VALUES ('Finance', 'Building D');
INSERT INTO departments (department_name, office_location) VALUES ('Human Resources', 'Building E');

INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) 
VALUES ('John', 'Doe', 'john.doe@company.com', 85000, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) 
VALUES ('Jane', 'Smith', 'jane.smith@company.com', 92000, 1, '2019-05-20');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) 
VALUES ('Alice', 'Johnson', 'alice.j@company.com', 78000, 2, '2021-03-10');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) 
VALUES ('Bob', 'Brown', 'bob.b@company.com', 75000, 3, '2022-02-01');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) 
VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 88000, 4, '2018-11-12');

INSERT INTO projects (project_name, start_date, end_date, budget, manager_id) 
VALUES ('Infrastructure Upgrade', '2023-01-01', '2023-12-31', 500000, 1);
INSERT INTO projects (project_name, start_date, end_date, budget, manager_id) 
VALUES ('Market Expansion', '2023-06-01', '2024-06-01', 250000, 2);

INSERT INTO project_members (project_id, employee_id, role_description) 
VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) 
VALUES (1, 3, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_description) 
VALUES (2, 4, 'Strategy Planner');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, status, deadline) 
VALUES (1, 'Server Migration', 1, 1, 'In Progress', '2023-10-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, status, deadline) 
VALUES (1, 'Database Indexing', 3, 2, 'Pending', '2023-11-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, status, deadline) 
VALUES (2, 'Campaign Planning', 4, 1, 'Started', '2023-09-15 12:00:00');

GRANT SELECT ON departments, employees, projects, project_members, project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects, project_tasks, project_members TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET description = 'Core infrastructure upgrade for the data center' WHERE id = 1;
UPDATE projects SET description = 'Expanding market reach into the west coast' WHERE id = 2;

UPDATE departments SET budget_limit = 1000000 WHERE id = 1;
UPDATE departments SET budget_limit = 500000 WHERE id = 2;
UPDATE departments SET budget_limit = 300000 WHERE id = 3;
UPDATE departments SET budget_limit = 800000 WHERE id = 4;
UPDATE departments SET budget_limit = 200000 WHERE id = 5;

UPDATE project_tasks SET notes = 'Priority 1 task' WHERE priority_level = 1;
UPDATE project_tasks SET notes = 'Priority 2 task' WHERE priority_level = 2;

CREATE VIEW active_employee_projects AS 
SELECT e.first_name, e.last_name, p.project_name 
FROM employees e 
JOIN project_members pm ON e.id = pm.employee_id 
JOIN projects p ON pm.project_id = p.id 
WHERE e.is_active = TRUE;

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, status, deadline, notes)
VALUES (1, 'Documentation', 2, 3, 'Not Started', '2023-12-01 09:00:00', 'Write API docs');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, status, deadline, notes)
VALUES (2, 'Social Media Blast', 4, 2, 'Not Started', '2023-10-15 09:00:00', 'Prepare posts');

DELETE FROM project_tasks WHERE id = 1;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_phone;
ALTER TABLE projects RENAME COLUMN description TO project_summary;

INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date, is_active, contact_phone)
VALUES ('Frank', 'Miller', 'frank.m@company.com', 60000, 5, '2023-01-01', TRUE, '555-0999');

INSERT INTO project_members (project_id, employee_id, role_description)
VALUES (2, 6, 'Junior Analyst');

UPDATE project_tasks SET status = 'Completed' WHERE status = 'Started';

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE id = 1;
UPDATE projects SET category = 'Marketing' WHERE id = 2;

SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM projects WHERE budget > 300000;
SELECT COUNT(*) FROM project_tasks WHERE status = 'Pending';

ALTER TABLE employees ADD COLUMN certification_level INTEGER;
UPDATE employees SET certification_level = 1 WHERE id < 5;
UPDATE employees SET certification_level = 2 WHERE id >= 5;

INSERT INTO departments (department_name, office_location, budget_limit)
VALUES ('Legal', 'Building F', 400000);

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
UPDATE project_members SET hours_allocated = 40 WHERE project_id = 1;
UPDATE project_members SET hours_allocated = 20 WHERE project_id = 2;