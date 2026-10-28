DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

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
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE,
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(id),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO hr_admin;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-05-22', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-08-10', 75000, 2);

INSERT INTO projects (title, start_date, end_date, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, start_date, end_date, priority_level) VALUES ('Security Audit', '2023-06-01', '2023-09-01', 2);

INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (1, 1, 'Setup Kubernetes Cluster', '2023-05-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (1, 2, 'Migrate Database', '2023-06-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, deadline) VALUES (2, 2, 'Run Pen Test', '2023-07-01 17:00:00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'Ray' WHERE first_name = 'Bob';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Charlie';

UPDATE projects SET status = 'in-progress' WHERE title = 'Cloud Migration';
UPDATE projects SET status = 'in-progress' WHERE title = 'Security Audit';

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR001' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';

UPDATE project_tasks SET priority = 'high' WHERE description LIKE 'Migrate%';
UPDATE project_tasks SET priority = 'low' WHERE description = 'Run Pen Test';

INSERT INTO employee_departments (employee_id, department_id, assignment_date) VALUES (1, 1, '2020-01-15');
INSERT INTO employee_departments (employee_id, department_id, assignment_date) VALUES (2, 1, '2019-05-22');
INSERT INTO employee_departments (employee_id, department_id, assignment_date) VALUES (3, 2, '2021-08-10');

COMMIT;