DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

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
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_milestones TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 78000, 'Software Developer');

INSERT INTO projects (department_id, name, description, start_date, end_date, priority, status) 
VALUES (1, 'Migration Alpha', 'System database migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (department_id, name, description, start_date, end_date, priority, status) 
VALUES (1, 'Cloud Sync', 'Sync local data to cloud', '2023-06-01', '2023-11-30', 2, 'Planning');

INSERT INTO project_milestones (project_id, title, deadline, is_completed, estimated_hours) 
VALUES (1, 'Requirements Gathering', '2023-02-01', TRUE, 40);
INSERT INTO project_milestones (project_id, title, deadline, is_completed, estimated_hours) 
VALUES (1, 'Database Schema Design', '2023-03-01', TRUE, 80);
INSERT INTO project_milestones (project_id, title, deadline, is_completed, estimated_hours) 
VALUES (2, 'API Authentication', '2023-07-01', FALSE, 120);

INSERT INTO project_assignments (employee_id, project_id, role_in_project, allocation_percentage) 
VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (employee_id, project_id, role_in_project, allocation_percentage) 
VALUES (2, 1, 'Full Stack Dev', 100);
INSERT INTO project_assignments (employee_id, project_id, role_in_project, allocation_percentage) 
VALUES (2, 2, 'DevOps Support', 50);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE project_milestones ALTER COLUMN estimated_hours SET DEFAULT 0;