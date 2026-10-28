DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 3000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Seattle', 800000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('Alice', 'Smith', 'alice@example.com', 95000, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('Bob', 'Jones', 'bob@example.com', 85000, 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@example.com', 70000, 2, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('Diana', 'Prince', 'diana@example.com', 120000, 3, '2018-06-10');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('Edward', 'Norton', 'edward@example.com', 65000, 4, '2022-02-14');

INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Cloud Migration', 'Moving infra to AWS', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Internal Portal', 'HR Dashboard', '2023-05-01', '2023-10-01', 'in-progress');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Marketing Campaign', 'Social media outreach', '2023-06-01', '2023-09-01', 'active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Sales Audit', 'Q3 Financial review', '2023-07-01', '2023-08-01', 'pending');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Support Tool', 'New ticketing system', '2023-08-01', '2023-12-01', 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (1, 'Define Architecture', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (1, 'Data Migration', 2, '2023-05-01', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (2, 'Design DB Schema', 1, '2023-06-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (3, 'Copywriting', 4, '2023-07-01', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (4, 'Inventory Check', 5, '2023-07-15', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET manager_id = 1, priority_level = 'High' WHERE id = 1;
UPDATE projects SET manager_id = 1, priority_level = 'Medium' WHERE id = 2;
UPDATE projects SET manager_id = 4, priority_level = 'High' WHERE id = 3;
UPDATE projects SET manager_id = 5, priority_level = 'Low' WHERE id = 4;
UPDATE projects SET manager_id = 5, priority_level = 'Medium' WHERE id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE id = 2;
UPDATE departments SET internal_code = 'MAR-01' WHERE id = 3;
UPDATE departments SET internal_code = 'SAL-01' WHERE id = 4;
UPDATE departments SET internal_code = 'SUP-01' WHERE id = 5;

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 38 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 85 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 20 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 30, actual_hours = 25 WHERE id = 4;
UPDATE project_tasks SET estimated_hours = 50, actual_hours = 0 WHERE id = 5;

ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO project_members (project_id, employee_id, role, hours_logged) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_members (project_id, employee_id, role, hours_logged) VALUES (1, 2, 'Developer', 80);
INSERT INTO project_members (project_id, employee_id, role, hours_logged) VALUES (2, 1, 'Architect', 20);
INSERT INTO project_members (project_id, employee_id, role, hours_logged) VALUES (3, 4, 'Manager', 30);
INSERT INTO project_members (project_id, employee_id, role, hours_logged) VALUES (4, 5, 'Analyst', 25);