DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER,
    office_location VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    head_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assignment_date DATE,
    contribution_score FLOAT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary, office_location) VALUES ('John', 'Doe', 'john.doe@company.com', 75000, 'New York');
INSERT INTO employees (first_name, last_name, email, salary, office_location) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 82000, 'London');
INSERT INTO employees (first_name, last_name, email, salary, office_location) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 95000, 'Tokyo');
INSERT INTO employees (first_name, last_name, email, salary, office_location) VALUES ('Bob', 'Brown', 'bob.b@company.com', 68000, 'Berlin');
INSERT INTO employees (first_name, last_name, email, salary, office_location) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 72000, 'Paris');

INSERT INTO departments (dept_name, head_id, budget, established_date) VALUES ('Engineering', 3, 5000000, '2020-01-01');
INSERT INTO departments (dept_name, head_id, budget, established_date) VALUES ('Marketing', 2, 2500000, '2020-06-15');
INSERT INTO departments (dept_name, head_id, budget, established_date) VALUES ('Human Resources', 1, 1200000, '2021-03-10');

INSERT INTO projects (project_name, dept_id, status, priority_level) VALUES ('Cloud Migration', 1, 'In Progress', 1);
INSERT INTO projects (project_name, dept_id, status, priority_level) VALUES ('Global Campaign', 2, 'Planning', 2);
INSERT INTO projects (project_name, dept_id, status, priority_level) VALUES ('Office Renovation', 3, 'Completed', 3);

INSERT INTO project_members (project_id, employee_id, role, contribution_score) VALUES (1, 3, 'Lead Architect', 9.5);
INSERT INTO project_members (project_id, employee_id, role, contribution_score) VALUES (1, 4, 'Developer', 8.2);
INSERT INTO project_members (project_id, employee_id, role, contribution_score) VALUES (2, 2, 'Coordinator', 7.8);
INSERT INTO project_members (project_id, employee_id, role, contribution_score) VALUES (3, 1, 'HR Lead', 8.9);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, priority) VALUES (1, 'Setup Kubernetes', 3, 40, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, priority) VALUES (1, 'Refactor Database', 4, 120, 'Critical');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, priority) VALUES (2, 'Design Banners', 2, 20, 'Medium');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, priority) VALUES (3, 'Order Furniture', 1, 10, 'Low');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, priority) VALUES (3, 'Paint Walls', 5, 30, 'Medium');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(16, 2);
ALTER TABLE project_members ALTER COLUMN contribution_score TYPE NUMERIC(5, 2);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE employees RENAME COLUMN internal_rank TO seniority_level;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE project_tasks RENAME COLUMN notes TO description;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_worked NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;