DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    email_contact VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    phone_number VARCHAR(20),
    office_room VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    budget_allocated INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(255),
    category VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    priority VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    tags TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget, head_of_department) VALUES ('Engineering', 'Building A', 500000, 'Alice Smith');
INSERT INTO departments (name, location, budget, head_of_department) VALUES ('Marketing', 'Building B', 250000, 'Bob Jones');
INSERT INTO departments (name, location, budget, head_of_department) VALUES ('Human Resources', 'Building C', 150000, 'Charlie Brown');
INSERT INTO departments (name, location, budget, head_of_department) VALUES ('Sales', 'Building D', 300000, 'David Wilson');
INSERT INTO departments (name, location, budget, head_of_department) VALUES ('IT Support', 'Building A', 200000, 'Eve Davis');

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 'Manager', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2020-03-22', 'Director', 2, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 'HR Manager', 3, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', '2022-02-01', 'Lead Developer', 1, 90000);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, salary) VALUES ('Frank', 'Miller', 'frank@company.com', '2022-05-15', 'Analyst', 4, 65000);

INSERT INTO projects (project_name, description, start_date, status, budget_allocated) VALUES ('Migration Alpha', 'Database Migration', '2023-01-01', 'Active', 100000);
INSERT INTO projects (project_name, description, start_date, status, budget_allocated) VALUES ('Marketing Reach', 'New Ads Campaign', '2023-02-01', 'Planned', 50000);
INSERT INTO projects (project_name, description, start_date, status, budget_allocated) VALUES ('HR Portal', 'Employee Portal Update', '2023-03-01', 'In Progress', 75000);
INSERT INTO projects (project_name, description, start_date, status, budget_allocated) VALUES ('Sales Tool', 'CRM Integration', '2023-04-01', 'Active', 120000);
INSERT INTO projects (project_name, description, start_date, status, budget_allocated) VALUES ('Security Audit', 'General System Audit', '2023-05-01', 'Planned', 30000);

INSERT INTO tasks (project_id, title, description, assigned_to, status, priority) VALUES (1, 'Schema Design', 'Define Tables', 4, 'Done', 'High');
INSERT INTO tasks (project_id, title, description, assigned_to, status, priority) VALUES (1, 'Data Import', 'Move old data', 4, 'In Progress', 'High');
INSERT INTO tasks (project_id, title, description, assigned_to, status, priority) VALUES (2, 'Design Banners', 'Visual Assets', 2, 'Planned', 'Medium');
INSERT INTO tasks (project_id, title, description, assigned_to, status, priority) VALUES (3, 'Profile Page', 'Implement Profile', 3, 'In Progress', 'High');
INSERT INTO tasks (project_id, title, description, assigned_to, status, priority) VALUES (4, 'API Connection', 'Integrate Sales API', 5, 'Planned', 'Medium');

INSERT INTO project_assignments (project_id, employee_id, role_name, hours_per_week) VALUES (1, 4, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_per_week) VALUES (2, 2, 'Supervisor', 10);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_per_week) VALUES (3, 3, 'Coordinator', 20);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_per_week) VALUES (4, 5, 'Analyst', 35);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_per_week) VALUES (5, 1, 'Overseer', 5);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN final_evaluation_score INTEGER;