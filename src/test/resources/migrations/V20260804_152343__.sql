DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments, employees, projects, tasks, task_comments, project_assignments TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('Sales', 300000.00), ('Human Resources', 100000.00), ('Operations', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) 
VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15'), 
       (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, '2019-03-22'),
       (2, 'Alice', 'Johnson', 'alice.j@corp.com', 75000, '2021-06-10'),
       (3, 'Bob', 'Brown', 'bob.b@corp.com', 70000, '2022-11-05'),
       (4, 'Charlie', 'Davis', 'charlie.d@corp.com', 65000, '2023-01-20');

INSERT INTO projects (title, start_date, end_date, status) 
VALUES ('Cloud Migration', '2023-05-01', '2024-05-01', 'In Progress'),
       ('Brand Refresh', '2023-08-01', '2023-12-31', 'Completed'),
       ('Global Sales Expansion', '2024-01-01', '2025-01-01', 'Planning'),
       ('System Audit', '2024-02-01', '2024-03-01', 'Active'),
       ('Office Move', '2024-06-01', '2024-07-01', 'Pending');

INSERT INTO tasks (project_id, assigned_to, description, priority, deadline)
VALUES (1, 1, 'Architecture Design', 1, '2023-06-01 17:00:00'),
       (1, 2, 'Database Migration', 1, '2023-07-01 17:00:00'),
       (2, 3, 'Website Assets Update', 2, '2023-09-01 17:00:00'),
       (3, 4, 'Market Research', 3, '2024-02-01 17:00:00'),
       (4, 1, 'Security Logs Review', 2, '2024-02-15 17:00:00');

INSERT INTO project_assignments (project_id, employee_id, role)
VALUES (1, 1, 'Lead Architect'),
       (1, 2, 'Senior Developer'),
       (2, 3, 'Designer'),
       (3, 4, 'Sales Lead'),
       (4, 1, 'Auditor');

INSERT INTO task_comments (task_id, content) VALUES (1, 'Initial phase completed'), (2, 'Migrating schemas now'), (3, 'Waiting for brand guidelines');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE employees SET office_location = 'New York' WHERE employee_id = 1;

INSERT INTO departments (name, budget, internal_code) VALUES ('Research', 400000.00, 'RES-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, office_location) VALUES (6, 'Eve', 'White', 'eve.w@corp.com', 95000, '2024-01-01', 'London');
INSERT INTO projects (title, status, budget_estimate) VALUES ('AI Prototype', 'Active', 50000.00);
INSERT INTO tasks (project_id, description, estimated_hours) VALUES (6, 'Algorithm Training', 120);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (6, 6, 'Lead Researcher');

UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;
UPDATE projects SET manager_id = 3 WHERE project_id = 3;
UPDATE tasks SET actual_hours = 35 WHERE task_id = 1;
UPDATE employees SET active_status = FALSE WHERE employee_id = 5;

INSERT INTO task_comments (task_id, content, author_id) VALUES (6, 'Research ongoing', 6);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 3, 'Logistics Manager');
UPDATE departments SET budget = budget + 10000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 4;
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Frank', 'Black', 'frank.b@corp.com', 88000);
UPDATE tasks SET deadline = '2024-12-31 17:00:00' WHERE task_id = 4;
UPDATE employees SET phone_number = '555-0202' WHERE employee_id = 6;
UPDATE projects SET priority_level = 5 WHERE project_id = 6;
INSERT INTO tasks (project_id, description) VALUES (2, 'Finalize reports');
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE tasks SET actual_hours = 110 WHERE task_id = 6;