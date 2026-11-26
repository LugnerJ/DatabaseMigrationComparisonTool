DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 200000, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 100000, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Sales', 300000, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Finance', 150000, 'Building E');

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-10', 95000, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-02-15', 98000, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-05-20', 85000, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (104, 3, 'Bob', 'Wilson', 'bob.wilson@corp.com', '2022-03-01', 70000, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (105, 4, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2020-08-12', 90000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 50000, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id) VALUES (2, 'Beta', '2023-02-01', '2024-02-01', 2, 75000, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id) VALUES (3, 'Gamma', '2023-03-01', '2023-09-01', 3, 30000, 103);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id) VALUES (4, 'Delta', '2023-04-01', '2024-04-01', 1, 100000, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id) VALUES (5, 'Epsilon', '2023-05-01', '2023-11-01', 2, 45000, 105);

INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (1, 1, 'Requirement Analysis', 'Analyze initial needs', 101, '2023-02-01', 'Completed');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (2, 1, 'Architecture Design', 'Define system structure', 102, '2023-03-01', 'In Progress');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (3, 2, 'Market Research', 'Competitive analysis', 103, '2023-04-01', 'Pending');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (4, 3, 'HR Policy Review', 'Update manual', 104, '2023-05-01', 'In Progress');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (5, 4, 'Sales Outreach', 'Cold call campaign', 105, '2023-06-01', 'Pending');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(15);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN qualification VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_level INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders_count INTEGER;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN urgency_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;