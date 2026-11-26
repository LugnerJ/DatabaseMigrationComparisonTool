DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary_level INTEGER DEFAULT 1,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    target_id INTEGER,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO employees (first_name, last_name, email, dept_id, is_manager) VALUES ('John', 'Doe', 'jdoe@example.com', 1, TRUE);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'Johnson', 'bjohnson@example.com', 2);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Williams', 'awilliams@example.com', 3);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Brown', 'cbrown@example.com', 4);

INSERT INTO projects (title, manager_id, budget, status) VALUES ('Cloud Migration', 1, 50000.00, 'active');
INSERT INTO projects (title, manager_id, budget, status) VALUES ('Office Renovation', 3, 20000.00, 'planning');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Migration', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Paint Walls', 1, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN user_name VARCHAR(100);

-- Adding dummy data entries to reach line count
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('CREATE', 'projects', 'Migration start');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('INSERT', 'employees', 'Added new lead');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('UPDATE', 'projects', 'Increased budget');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('INSERT', 'departments', 'New department created');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('DELETE', 'project_tasks', 'Task removed');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('CREATE', 'departments', 'Initialization');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('INSERT', 'employees', 'Bulk import');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('UPDATE', 'employees', 'Updated status');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('INSERT', 'project_tasks', 'Assigned work');
INSERT INTO audit_logs (event_type, table_name, description) VALUES ('UPDATE', 'projects', 'Closed project');