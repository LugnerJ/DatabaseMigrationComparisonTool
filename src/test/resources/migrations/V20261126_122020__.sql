DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    due_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2);

INSERT INTO projects (title, description, start_date, end_date, owner_id) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-06-01', '2023-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, owner_id) VALUES ('Brand Refresh', 'Update visual identity', '2023-07-01', '2023-09-30', 3);

INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (1, 'Initial Audit', 'Done', 1, '2023-06-15');
INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (1, 'Data Backup', 'In Progress', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (2, 'Design Concepts', 'Pending', 2, '2023-07-15');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;

UPDATE departments SET internal_code = 'ENG-01', location = 'Building A' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01', location = 'Building B' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-01', location = 'Building C' WHERE name = 'Human Resources';

SELECT d.name, e.first_name, p.title 
FROM departments d 
JOIN employees e ON d.id = e.department_id 
JOIN projects p ON e.id = p.owner_id;

SELECT * FROM project_tasks WHERE status = 'Pending' AND priority > 1;

UPDATE projects SET budget_estimate = 100000.00 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_estimate = 50000.00 WHERE title = 'Brand Refresh';

ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE project_tasks RENAME COLUMN due_date TO completion_deadline;

SELECT count(*) FROM employees;
SELECT sum(budget) FROM departments;
SELECT avg(priority) FROM project_tasks;

DELETE FROM project_tasks WHERE status = 'Done' AND priority = 1;

SELECT * FROM employees WHERE joined_date > '2020-01-01';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM projects WHERE end_date > CURRENT_DATE;

INSERT INTO departments (name, budget, internal_code, location) VALUES ('Finance', 300000.00, 'FIN-01', 'Building D');
INSERT INTO employees (first_name, last_name, email, joined_date, department_id, phone_number) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-05-10', 4, '555-0199');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
UPDATE employees SET active = TRUE;

SELECT * FROM employees WHERE active = TRUE AND department_id IN (SELECT id FROM departments WHERE name = 'Engineering');
SELECT e.first_name, d.name FROM employees e LEFT JOIN departments d ON e.department_id = d.id;
SELECT title FROM projects WHERE description LIKE '%Cloud%';
SELECT * FROM project_tasks WHERE completion_deadline < '2024-01-01';
SELECT * FROM departments WHERE budget > 200000.00;