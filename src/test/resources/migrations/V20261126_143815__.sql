DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    updated_by INTEGER REFERENCES employees(employee_id),
    change_summary TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE analyst_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Building E');
INSERT INTO departments (name, budget, location) VALUES ('R&D', 800000.00, 'Building F');

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 92000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 2, 75000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 3, 65000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, 95000, 'Active');

INSERT INTO projects (project_name, priority, department_id) VALUES ('Cloud Migration', 1, 1);
INSERT INTO projects (project_name, priority, department_id) VALUES ('Global Launch', 2, 2);
INSERT INTO projects (project_name, priority, department_id) VALUES ('Internal Audit', 3, 4);

INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Refactor DB', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Update Security', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Campaign Setup', 'Completed');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'Planned';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN department_name_cache VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(50)