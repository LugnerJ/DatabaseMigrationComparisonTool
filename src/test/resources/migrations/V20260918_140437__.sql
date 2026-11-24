DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    allocated_hours INTEGER,
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_logs TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 80000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bob.brown@corp.com', 60000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'White', 'alice.white@corp.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Black', 'charlie.black@corp.com', 70000);

INSERT INTO projects (name, status, priority) VALUES ('Apollo', 'Active', 1);
INSERT INTO projects (name, status, priority) VALUES ('Zeus', 'Planning', 2);
INSERT INTO projects (name, status, priority) VALUES ('Hermes', 'Completed', 3);
INSERT INTO projects (name, status, priority) VALUES ('Athena', 'Active', 1);
INSERT INTO projects (name, status, priority) VALUES ('Demeter', 'Active', 2);

INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 1, 'Database Design', 5);
INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'API Integration', 8);
INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (2, 3, 'Requirement Gathering', 3);
INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (4, 4, 'Market Research', 4);
INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (5, 5, 'Budget Audit', 6);

INSERT INTO project_assignments (project_id, employee_id, role_name, allocated_hours) VALUES (1, 1, 'Lead Dev', 120);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocated_hours) VALUES (1, 2, 'Backend Dev', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocated_hours) VALUES (2, 3, 'HR Consultant', 40);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocated_hours) VALUES (4, 4, 'Lead Marketer', 80);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocated_hours) VALUES (5, 5, 'Finance Lead', 60);

INSERT INTO task_logs (task_id, log_entry, actor_id) VALUES (1, 'Initial phase completed', 1);
INSERT INTO task_logs (task_id, log_entry, actor_id) VALUES (2, 'API authentication added', 2);
INSERT INTO task_logs (task_id, log_entry, actor_id) VALUES (3, 'Meeting with stakeholders', 3);
INSERT INTO task_logs (task_id, log_entry, actor_id) VALUES (4, 'Competitor analysis drafted', 4);
INSERT INTO task_logs (task_id, log_entry, actor_id) VALUES (5, 'Quarterly report finalized', 5);