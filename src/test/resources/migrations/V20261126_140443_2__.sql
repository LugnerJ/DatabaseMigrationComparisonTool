DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_worked INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    record_id INTEGER,
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_task_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'London', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 400000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Johnson', 'alice.j@corp.com', '2019-11-05', 78000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Brown', 'bob.b@corp.com', '2022-07-10', 65000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.d@corp.com', '2023-01-20', 70000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Website Redesign', '2023-06-01', '2023-11-30', 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('New Product Launch', '2023-09-01', '2024-03-01', 3, 'Not Started');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Database setup', 'Initial DB schema', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'API Design', 'Define REST endpoints', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (2, 'Wireframes', 'Create UI sketches', 2, '2023-07-01');
INSERT INTO task_assignments (task_id, emp_id, hours_worked) VALUES (1, 1, 40);
INSERT INTO task_assignments (task_id, emp_id, hours_worked) VALUES (2, 2, 35);
INSERT INTO task_assignments (task_id, emp_id, hours_worked) VALUES (3, 3, 20);
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('employees', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('employees', 'INSERT', 2, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('employees', 'INSERT', 3, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('employees', 'INSERT', 4, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('employees', 'INSERT', 5, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('projects', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('projects', 'INSERT', 2, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('projects', 'INSERT', 3, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('project_tasks', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('project_tasks', 'INSERT', 2, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('project_tasks', 'INSERT', 3, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('task_assignments', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('task_assignments', 'INSERT', 2, 'admin');
INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('task_assignments', 'INSERT', 3, 'admin')