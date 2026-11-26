DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(50),
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority SMALLINT,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON employees TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 150000.00, 'Building B', 'HR01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building C', 'MKT01');

INSERT INTO employees (first_name, last_name, email, salary, department_id, middle_name) VALUES ('John', 'Doe', 'john.doe@example.com', 85000, 1, 'Quincy');
INSERT INTO employees (first_name, last_name, email, salary, department_id, middle_name) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 92000, 1, 'Marie');
INSERT INTO employees (first_name, last_name, email, salary, department_id, middle_name) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 75000, 2, 'Ann');

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 100000, 'active', 1);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Cloud Transition', '2023-06-01', '2024-06-01', 250000, 'active', 2);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) VALUES (1, 'Schema design phase', 1, 1, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) VALUES (1, 'Data extraction logic', 2, 2, '2023-04-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) VALUES (2, 'Infrastructure audit', 1, 3, '2023-07-01 17:00:00');

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';

-- Ensuring multiple lines of logic for complexity
INSERT INTO employee_departments (employee_id, department_id, assignment_date, role_name) SELECT id, department_id, hire_date, 'Permanent' FROM employees WHERE department_id IS NOT NULL;

-- Finalizing index creation
CREATE INDEX idx_emp_lastname ON employees(last_name);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);

GRANT USAGE ON SCHEMA public TO guest_user;
GRANT USAGE ON SCHEMA public TO developer_role;
GRANT USAGE ON SCHEMA public TO manager_role;