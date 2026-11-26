DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    deadline DATE,
    completion_percentage INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 1500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 3000000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000.00, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('David', 'Davis', 'david@company.com', 90000.00, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Eve', 'Miller', 'eve@company.com', 80000.00, 4);

INSERT INTO projects (title, description, manager_id) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', 1);
INSERT INTO projects (title, description, manager_id) VALUES ('HR Portal', 'New employee management system', 3);
INSERT INTO projects (title, description, manager_id) VALUES ('Budget Audit', 'Annual financial audit', 4);
INSERT INTO projects (title, description, manager_id) VALUES ('Social Campaign', 'Summer marketing campaign', 5);
INSERT INTO projects (title, description, manager_id) VALUES ('Facility Upgrade', 'Renovating Building A', 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Initial Analysis', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Backup', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (2, 'Frontend Design', 3, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (3, 'Review Ledgers', 4, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (4, 'Ad Placement', 5, 2);

ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);