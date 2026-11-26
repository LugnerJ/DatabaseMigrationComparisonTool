DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    complexity_score INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2020-02-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 2, '2021-03-10', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.b@company.com', 3, '2019-06-20', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, '2022-01-05', 90000);

INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Cloud Migration', 'Migrate servers to AWS', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('New Website', 'Launch new brand site', '2023-02-01', '2023-08-01', 2, 'Planned');
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Hiring Drive', 'Recruit 50 new developers', '2023-03-01', '2023-09-01', 3, 'Active');
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Audit 2023', 'Annual financial review', '2023-04-01', '2023-10-01', 4, 'Active');
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Office Renovation', 'Redesign workspace', '2023-05-01', '2023-11-01', 5, 'Planned');

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Complete', '2023-04-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 2 Complete', '2023-08-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Design Draft', '2023-03-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Job Fair 1', '2023-05-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (4, 'Interim Report', '2023-06-01');

INSERT INTO project_tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (1, 'Setup VPC', 1, 1, 8);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (1, 'Database Schema', 2, 2, 7);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (2, 'Homepage CSS', 3, 3, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (3, 'Post Job Ads', 4, 1, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (4, 'Verify Invoices', 5, 2, 9);

INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (2, 1, 'Database Admin', 120);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (3, 2, 'Designer', 80);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (4, 3, 'HR Lead', 40);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (5, 4, 'Accountant', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_estimate INTEGER;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;