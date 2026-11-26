DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100),
    employment_status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE company_meta (
    key VARCHAR(50) PRIMARY KEY,
    value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS', 'Building C', 300000);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building A', 150000);
INSERT INTO departments (name, code, location, budget) VALUES ('Product', 'PRD', 'Building B', 400000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-15', 1, 85000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-07-20', 2, 70000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('David', 'Davis', 'david@company.com', '2022-02-01', 3, 75000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Eve', 'Evans', 'eve@company.com', '2023-01-10', 5, 90000, 'Product Manager');

INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Alpha', 'Core infrastructure migration', '2024-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Beta', 'Customer outreach campaign', '2024-02-01', 2, 2);
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Gamma', 'Q1 Sales drive', '2024-03-01', 3, 1);

INSERT INTO project_tasks (project_id, task_name, status, assigned_to, deadline, estimated_hours) VALUES (1, 'Setup DB', 'In Progress', 1, '2024-04-01', 40);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, deadline, estimated_hours) VALUES (1, 'API Design', 'Pending', 2, '2024-04-15', 60);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, deadline, estimated_hours) VALUES (2, 'Design Assets', 'Completed', 3, '2024-03-20', 20);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, deadline, estimated_hours) VALUES (3, 'Lead Generation', 'In Progress', 4, '2024-05-01', 80);

INSERT INTO company_meta (key, value) VALUES ('version', '1.0.0');
INSERT INTO company_meta (key, value) VALUES ('environment', 'production');
INSERT INTO company_meta (key, value) VALUES ('max_employees', '500');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;