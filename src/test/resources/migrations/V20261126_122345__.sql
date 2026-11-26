DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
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
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO team_lead;
GRANT SELECT ON employees TO team_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_members TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 750000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-07-10', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2023-01-20', 65000);

INSERT INTO projects (title, description, start_date, end_date, status, lead_id) VALUES ('Alpha', 'Core System Upgrade', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, end_date, status, lead_id) VALUES ('Beta', 'Market Research', '2024-02-01', '2024-06-01', 'Planning', 4);
INSERT INTO projects (title, description, start_date, end_date, status, lead_id) VALUES ('Gamma', 'Hiring Portal', '2024-03-01', '2024-09-01', 'Planning', 3);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, is_completed) VALUES (1, 1, 'Design DB', 1, '2024-02-15', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, is_completed) VALUES (1, 2, 'Build Backend', 1, '2024-04-15', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, is_completed) VALUES (2, 4, 'Competitor Analysis', 2, '2024-03-30', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, is_completed) VALUES (3, 3, 'Draft Requirements', 3, '2024-04-15', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN assigned_hours INTEGER DEFAULT 40;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);