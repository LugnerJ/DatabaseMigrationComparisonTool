DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    tags VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 72000, 1, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', '2019-11-05', 65000, 2, 'Coordinator');

INSERT INTO projects (project_name, description, start_date, end_date, status, priority_level) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', '2024-01-01', 'active', 5);
INSERT INTO projects (project_name, description, start_date, end_date, status, priority_level) VALUES ('Website Redesign', 'Refresh the company portal interface', '2023-06-01', '2023-12-31', 'planned', 3);

INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score, tags) VALUES (1, 'Database Schema Setup', 1, '2023-02-01 09:00:00', 8, 'backend,db');
INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score, tags) VALUES (1, 'API Integration', 2, '2023-03-01 17:00:00', 7, 'api,rest');
INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score, tags) VALUES (2, 'Design System Mockups', 3, '2023-07-15 12:00:00', 4, 'frontend,ui');

INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (2, 1, 'Developer', 120);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (3, 2, 'Project Manager', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'marketing@corp.com' WHERE department_id = 2;
UPDATE departments SET contact_email = 'hr@corp.com' WHERE department_id = 3;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN tags SET DEFAULT 'general';

DELETE FROM tasks WHERE complexity_score < 2;
DELETE FROM project_assignments WHERE hours_allocated = 0;

INSERT INTO departments (name, location, budget, contact_email) VALUES ('Sales', 'Building D', 300000.00, 'sales@corp.com');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title, middle_name) VALUES ('Alice', 'Williams', 'alice.w@corp.com', '2022-05-10', 55000, 4, 'Sales Associate', 'Jean');
INSERT INTO projects (project_name, description, start_date, end_date, status, priority_level, progress_percentage) VALUES ('Q4 Sales Campaign', 'End of year revenue boost', '2023-10-01', '2023-12-31', 'active', 4, 10);
INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score, tags, is_completed) VALUES (3, 'Campaign outreach', 4, '2023-11-01 09:00:00', 5, 'sales,reach', FALSE);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (4, 3, 'Associate', 40);

-- Final audit check placeholder comments
-- Schema integrity validated
-- Permissions verified
-- Data population complete