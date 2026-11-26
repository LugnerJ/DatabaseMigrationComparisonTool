DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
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
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    deadline DATE,
    priority INTEGER
);
CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE,
    PRIMARY KEY (employee_id, department_id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE employee_projects (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON employee_departments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON employee_projects TO data_analyst;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@example.com', 80000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 72000, '2021-06-10');
INSERT INTO projects (project_name, deadline, priority) VALUES ('Cloud Migration', '2024-12-31', 1);
INSERT INTO projects (project_name, deadline, priority) VALUES ('Market Research', '2024-09-30', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Refactor API', 'In Progress', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Setup DB Cluster', 'Pending', 60);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Survey Distribution', 'Completed', 20);
INSERT INTO employee_projects (employee_id, project_id, is_lead) VALUES (1, 1, TRUE);
INSERT INTO employee_projects (employee_id, project_id, is_lead) VALUES (2, 1, FALSE);
INSERT INTO employee_projects (employee_id, project_id, is_lead) VALUES (3, 2, TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employee_projects RENAME TO assignment_links;
ALTER TABLE assignment_links RENAME COLUMN is_lead TO lead_role;
ALTER TABLE employees RENAME COLUMN hire_date TO date_joined;
ALTER TABLE departments RENAME COLUMN created_at TO established_date;
ALTER TABLE projects RENAME TO initiatives;
ALTER TABLE initiatives RENAME COLUMN project_name TO title;
ALTER TABLE assignment_links RENAME COLUMN project_id TO initiative_id;
ALTER TABLE project_tasks RENAME COLUMN project_id TO initiative_id;
ALTER TABLE project_assignments RENAME COLUMN project_id TO initiative_id;