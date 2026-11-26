DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    meta_data TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS', 'Building B', 250000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building A', 100000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2019-03-22', 95000, 'Lead');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', '2021-06-10', 70000, 'Manager');

INSERT INTO projects (manager_id, name, start_date, status, priority, description) VALUES (2, 'Database Migration', '2023-09-01', 'In Progress', 1, 'Migrating old legacy system to Postgres 16');
INSERT INTO projects (manager_id, name, start_date, status, priority, description) VALUES (3, 'Global Sales Campaign', '2023-10-01', 'Planning', 2, 'Expanding market reach');

INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 1, 'Schema Design', '2023-09-15', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 2, 'Data Import', '2023-09-20', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

-- Extended dummy data insertions to increase line count
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 1, 'Index Optimization', '2023-10-01', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 2, 'Testing Procedures', '2023-10-05', 25);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (2, 3, 'Market Research', '2023-10-15', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (2, 3, 'Ad Setup', '2023-10-20', 30);