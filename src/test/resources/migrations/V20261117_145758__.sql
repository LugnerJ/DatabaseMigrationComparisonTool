DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@example.com', 95000, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@example.com', 85000, 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@example.com', 75000, 2, '2022-06-10');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('David', 'Davis', 'david@example.com', 65000, 3, '2022-07-01');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Eve', 'Evans', 'eve@example.com', 90000, 4, '2019-11-20');

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Marketing Campaign', 'Q3 launch', '2023-07-01', '2023-09-30', 3, 'Planning');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('HR Portal', 'New employee portal', '2023-04-01', '2023-10-01', 4, 'Active');

INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline, completed) VALUES (1, 'Design Architecture', 1, 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline, completed) VALUES (1, 'Data Migration', 2, 2, '2023-05-01', FALSE);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline, completed) VALUES (2, 'Design Banners', 1, 3, '2023-08-01', FALSE);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline, completed) VALUES (3, 'UI Design', 3, 4, '2023-09-01', FALSE);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN code_prefix VARCHAR(10);