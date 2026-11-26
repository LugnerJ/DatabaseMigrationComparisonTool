DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_milestones TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;
GRANT SELECT ON project_assignments TO project_viewer;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2023-02-20', 75000.00);
INSERT INTO projects (name, description, start_date, lead_employee_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-03-01', 1, 'Active');
INSERT INTO project_tasks (project_id, title, priority, deadline) VALUES (1, 'Initial Audit', 1, '2023-04-01 09:00:00');
INSERT INTO project_tasks (project_id, title, priority, deadline) VALUES (1, 'Architecture Review', 2, '2023-04-15 17:00:00');
INSERT INTO project_tasks (project_id, title, priority, deadline) VALUES (1, 'Deployment', 3, '2023-05-01 12:00:00');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_duration INTERVAL;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.b@example.com', 3, '2023-06-01', 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'White', 'bob.w@example.com', 4, '2023-07-01', 95000.00);
INSERT INTO projects (name, description, start_date, lead_employee_id, status) VALUES ('Q3 Branding', 'Develop new marketing collateral', '2023-07-15', 2, 'Planning');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Concept Finalization', '2023-08-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Campaign Launch', '2023-09-01');
INSERT INTO project_tasks (project_id, title, priority, deadline) VALUES (2, 'Visual Mockups', 1, '2023-07-20 10:00:00');
INSERT INTO project_tasks (project_id, title, priority, deadline) VALUES (2, 'Copywriting', 2, '2023-07-25 15:00:00');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Coordinator');