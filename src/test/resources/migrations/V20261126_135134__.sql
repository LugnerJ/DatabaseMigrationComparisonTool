DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-10', 1, 92000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@company.com', '2019-07-22', 2, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Brown', 'bob.brown@company.com', '2022-11-05', 3, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', '2023-02-01', 4, 70000);

INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('API Migration', '2024-01-01', '2024-06-30', 'In Progress', 1);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Summer Campaign', '2024-04-01', '2024-08-31', 'Planning', 2);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Onboarding Portal', '2024-02-15', '2024-05-15', 'Review', 3);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Global Sales Expansion', '2024-05-01', '2024-12-31', 'Planning', 4);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Office Renovation', '2024-03-01', '2024-09-01', 'In Progress', 5);

INSERT INTO project_tasks (project_id, title, description, due_date, completed, priority, estimated_hours) VALUES (1, 'Refactor Auth', 'Cleanup JWT logic', '2024-02-28', FALSE, 1, 20);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, priority, estimated_hours) VALUES (1, 'DB Schema Update', 'Add new indexes', '2024-03-15', FALSE, 2, 10);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, priority, estimated_hours) VALUES (2, 'Design Assets', 'Create social media templates', '2024-05-01', FALSE, 2, 40);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, priority, estimated_hours) VALUES (3, 'Policy Upload', 'Upload new handbook', '2024-04-10', TRUE, 3, 5);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, priority, estimated_hours) VALUES (5, 'Paint Walls', 'Apply office branding', '2024-07-01', FALSE, 3, 100);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(id)