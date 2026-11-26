DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 95000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 88000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 75000, 'Active');

INSERT INTO projects (department_id, title, start_date, end_date, priority, budget_allocated) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1, 100000);
INSERT INTO projects (department_id, title, start_date, end_date, priority, budget_allocated) VALUES (1, 'Cloud Transition', '2024-02-01', '2024-06-01', 2, 50000);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, is_completed) VALUES (1, 1, 'Setup Schema', 'Define table structures', '2023-02-01', TRUE);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, is_completed) VALUES (1, 2, 'Migrate Data', 'Transfer records', '2023-03-01', FALSE);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, is_completed) VALUES (2, 1, 'Analyze Infrastructure', 'Audit current nodes', '2024-02-15', FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 400);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 300);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (2, 1, 'Architect', 200);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN meeting_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;