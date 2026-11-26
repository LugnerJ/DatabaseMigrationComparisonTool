DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name TEXT,
    phone_extension TEXT,
    office_number TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    status TEXT DEFAULT 'active',
    phone_number TEXT,
    address TEXT,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER DEFAULT 1,
    description TEXT,
    budget_limit NUMERIC(15,2),
    owner_id INTEGER,
    category TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    supervisor_id INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    weight INTEGER,
    description TEXT,
    manager_id INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    deadline DATE,
    dependency_task_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    project_id INTEGER REFERENCES projects(project_id),
    status TEXT DEFAULT 'pending',
    notes TEXT,
    created_by TEXT,
    approved_by TEXT,
    last_updated TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Berlin', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Paris', 300000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO projects (project_name, start_date, department_id, priority) VALUES ('Cloud Migration', '2023-01-01', 1, 3);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 Setup', '2023-03-01');
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours) VALUES (1, 'Define Architecture', 40);
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours) VALUES (1, 'Task Two', 20);
INSERT INTO project_assignments (task_id, project_id, status) VALUES (1, 1, 'in-progress');
INSERT INTO project_assignments (task_id, project_id, status) VALUES (2, 1, 'in-progress');