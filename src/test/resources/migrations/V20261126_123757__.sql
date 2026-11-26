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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building B', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', 65000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Diana', 'Evans', 'diana@company.com', 95000, 4);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Edward', 'Wilson', 'edward@company.com', 70000, 5);

INSERT INTO projects (title, start_date, department_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (title, start_date, department_id) VALUES ('Social Media Campaign', '2023-02-15', 2);
INSERT INTO projects (title, start_date, department_id) VALUES ('Performance Review Automation', '2023-03-10', 3);
INSERT INTO projects (title, start_date, department_id) VALUES ('Global Sales Expansion', '2023-04-05', 4);
INSERT INTO projects (title, start_date, department_id) VALUES ('Office Renovation', '2023-05-20', 5);

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Refactor Database Schema', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup CI/CD Pipeline', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Design Creative Assets', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Distribute Survey', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Market Analysis', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (5, 'Ordering Furniture', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Testing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Campaign Launch', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Analyze Feedback', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Draft Strategy', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);