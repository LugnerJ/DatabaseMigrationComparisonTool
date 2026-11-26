DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    birth_date DATE,
    is_contractor BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    project_code VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER,
    user_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    assigned_date DATE,
    allocation_percentage INTEGER
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    password_hash VARCHAR(255),
    role VARCHAR(50),
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments (name, budget, location, manager_name, office_code) VALUES ('Engineering', 500000.00, 'New York', 'Alice Smith', 'ENG01');
INSERT INTO departments (name, budget, location, manager_name, office_code) VALUES ('Marketing', 250000.00, 'London', 'Bob Jones', 'MKT01');
INSERT INTO departments (name, budget, location, manager_name, office_code) VALUES ('Finance', 750000.00, 'Tokyo', 'Charlie Brown', 'FIN01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 80000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-06-15', 85000, 'Lead Architect');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Mike', 'Wilson', 'mike.wilson@example.com', '2019-11-20', 60000, 'Marketing Specialist');
INSERT INTO projects (name, description, start_date, budget_allocated, status, priority) VALUES ('Alpha', 'Core infrastructure migration', '2023-01-01', 100000, 'In Progress', 1);
INSERT INTO projects (name, description, start_date, budget_allocated, status, priority) VALUES ('Beta', 'Market research project', '2023-03-01', 50000, 'Planned', 2);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours, complexity_level) VALUES (1, 1, 'Database schema update', 'Open', 20, 5);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours, complexity_level) VALUES (1, 2, 'API implementation', 'In Progress', 40, 8);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours, complexity_level) VALUES (2, 3, 'Consumer survey analysis', 'Open', 30, 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial draft completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Still working on authentication middleware.');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, allocation_percentage) VALUES (1, 1, 'Tech Lead', '2023-01-01', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, allocation_percentage) VALUES (1, 2, 'Backend Developer', '2023-01-01', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, allocation_percentage) VALUES (2, 3, 'Data Analyst', '2023-03-01', 50);
INSERT INTO users (username, password_hash, role) VALUES ('pm_admin', 'sha256_hashed_val_1', 'MANAGER');
INSERT INTO users (username, password_hash, role) VALUES ('data_analyst', 'sha256_hashed_val_2', 'ANALYST');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Associate';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE task_comments ALTER COLUMN is_public SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN is_contractor SET DEFAULT FALSE;