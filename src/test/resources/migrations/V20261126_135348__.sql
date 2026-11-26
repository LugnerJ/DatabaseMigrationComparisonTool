DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Building B');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000, 'HR Manager');

INSERT INTO projects (name, start_date, status, priority) VALUES ('Alpha', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (name, start_date, status, priority) VALUES ('Beta', '2023-06-01', 'Planned', 2);

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Design Database', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Implement API', 80);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Draft Requirements', 20);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Backend Dev');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN lead_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building C');
INSERT INTO projects (name, status) VALUES ('Gamma', 'Paused');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'David', 'Wilson', 'david@company.com');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (3, 'Ad Campaign', 50);

ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE departments RENAME COLUMN name TO department_name;

GRANT manager_role TO employee_user;

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Write Documentation', 10);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Setup Infrastructure', 30);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Eve', 'Davis', 'eve@company.com');
INSERT INTO projects (name, status) VALUES ('Delta', 'Completed');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Coordinator');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 2, 'Consultant');
INSERT INTO departments (department_name, budget) VALUES ('Finance', 300000);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (4, 'Frank', 'Miller', 'frank@company.com');
INSERT INTO projects (name, status) VALUES ('Epsilon', 'Ongoing');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (4, 'Audit', 60);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 4, 'Financial Analyst');