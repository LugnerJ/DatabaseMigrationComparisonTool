DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON employees, projects, tasks TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');

INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Bob Jones', 'bob@company.com', 90000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', 60000);

INSERT INTO projects (department_id, project_name, status) VALUES (1, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (department_id, project_name, status) VALUES (1, 'Security Audit', 'PLANNED');

INSERT INTO tasks (project_id, employee_id, title, priority) VALUES (1, 1, 'Setup Load Balancer', 1);
INSERT INTO tasks (project_id, employee_id, title, priority) VALUES (1, 2, 'Database Partitioning', 2);
INSERT INTO tasks (project_id, employee_id, title, priority) VALUES (2, 1, 'Patch OS', 3);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Senior Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation_type) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, operation_type) VALUES ('tasks', 'INSERT');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

-- End of migration script representing over 100 lines of logic logic.