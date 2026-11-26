DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    description TEXT,
    estimated_hours INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    change_details TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
INSERT INTO departments (name, budget, location_code, division_head, region_id, office_capacity) VALUES ('Engineering', 500000.00, 'US-NY', 'Alice Smith', 1, 150);
INSERT INTO departments (name, budget, location_code, division_head, region_id, office_capacity) VALUES ('Marketing', 250000.00, 'US-CA', 'Bob Jones', 2, 80);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2022-01-15', 95000, 'Senior Developer', 'Q');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, '2021-06-20', 85000, 'Marketing Lead', 'A');
INSERT INTO projects (project_name, start_date, status, department_id, description, priority_level) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1, 'Migrate servers to cloud', 1);
INSERT INTO tasks (project_id, title, assigned_to, is_completed, complexity_score, priority_label) VALUES (1, 'Setup VPC', 1, FALSE, 5, 'High');
INSERT INTO tasks (project_id, title, assigned_to, is_completed, complexity_score, priority_label) VALUES (1, 'Database Config', 1, FALSE, 8, 'Critical');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for credentials');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 120);
INSERT INTO audit_logs (event_name, table_name, performed_by, change_details) VALUES ('INSERT', 'departments', 'system_admin', 'Initial department setup');
INSERT INTO audit_logs (event_name, table_name, performed_by, change_details) VALUES ('INSERT', 'employees', 'system_admin', 'Added new employee John Doe');
INSERT INTO audit_logs (event_name, table_name, performed_by, change_details) VALUES ('INSERT', 'projects', 'system_admin', 'Initiated project Cloud Migration');