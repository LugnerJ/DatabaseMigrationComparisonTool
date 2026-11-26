DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building D', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, access_level) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000, 1, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, access_level) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2019-03-22', 72000, 1, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, access_level) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2021-06-10', 60000, 2, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, access_level) VALUES ('Diana', 'Evans', 'diana.evans@corp.com', '2018-11-05', 95000, 3, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, access_level) VALUES ('Edward', 'Franklin', 'edward.franklin@corp.com', '2022-02-14', 55000, 4, 1);

INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('New Website', 'Redesign company landing page', '2023-04-01', '2023-09-30', 'Planning', 4);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Employee Portal', 'Internal tool for payroll', '2023-05-01', '2023-11-15', 'Completed', 1);

INSERT INTO tasks (project_id, title, priority, assigned_to, due_date, completion_percentage) VALUES (1, 'Setup VPC', 1, 2, '2023-02-15 17:00:00', 100);
INSERT INTO tasks (project_id, title, priority, assigned_to, due_date, completion_percentage) VALUES (1, 'Deploy RDS', 1, 2, '2023-03-15 17:00:00', 80);
INSERT INTO tasks (project_id, title, priority, assigned_to, due_date, completion_percentage) VALUES (2, 'Wireframes', 2, 5, '2023-05-01 17:00:00', 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;

GRANT manager_role TO analyst_user;

INSERT INTO task_comments (task_id, comment_text, author_id, severity_score) VALUES (1, 'VPC setup completed successfully.', 2, 1);
INSERT INTO task_comments (task_id, comment_text, author_id, severity_score) VALUES (2, 'RDS instance pending configuration.', 2, 2);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 2, 'Lead Engineer', 160);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (2, 5, 'Designer', 80);

UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 1;
UPDATE employees SET job_title = 'Developer' WHERE emp_id = 2;
UPDATE employees SET job_title = 'HR Specialist' WHERE emp_id = 3;
UPDATE employees SET job_title = 'Marketing Manager' WHERE emp_id = 4;
UPDATE employees SET job_title = 'Junior Developer' WHERE emp_id = 5;

UPDATE projects SET priority_level = 1 WHERE status = 'In Progress';
UPDATE projects SET priority_level = 2 WHERE status = 'Planning';
UPDATE projects SET priority_level = 3 WHERE status = 'Completed';

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'SAL01' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'OPS01' WHERE name = 'Operations';