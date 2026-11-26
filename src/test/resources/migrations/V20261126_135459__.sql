DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS db_manager;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    head_of_department VARCHAR(100),
    floor_number INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    manager_id INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE,
    skills TEXT[]
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    status VARCHAR(50) DEFAULT 'planned',
    description TEXT,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100),
    affected_table VARCHAR(100),
    raw_query TEXT
);

CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO db_manager;

INSERT INTO departments (name, budget, location, head_of_department, floor_number) VALUES ('Engineering', 500000.00, 'North Wing', 'Alice Smith', 1);
INSERT INTO departments (name, budget, location, head_of_department, floor_number) VALUES ('Marketing', 200000.00, 'South Wing', 'Bob Jones', 2);
INSERT INTO departments (name, budget, location, head_of_department, floor_number) VALUES ('HR', 150000.00, 'East Wing', 'Charlie Brown', 3);
INSERT INTO departments (name, budget, location, head_of_department, floor_number) VALUES ('Sales', 300000.00, 'West Wing', 'Diana Prince', 1);
INSERT INTO departments (name, budget, location, head_of_department, floor_number) VALUES ('R&D', 800000.00, 'Annex', 'Edward Nigma', 4);

INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title, skills) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1, 'Senior Engineer', ARRAY['Java', 'SQL', 'Python']);
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title, skills) VALUES ('Jane', 'Roe', 'jane.roe@corp.com', 92000, 1, 'Lead Developer', ARRAY['C++', 'Rust', 'Go']);
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title, skills) VALUES ('Mike', 'Smith', 'mike.smith@corp.com', 60000, 2, 'Content Manager', ARRAY['Copywriting', 'SEO']);
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title, skills) VALUES ('Sara', 'Connor', 'sara.c@corp.com', 75000, 5, 'Researcher', ARRAY['Machine Learning', 'Physics']);
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title, skills) VALUES ('Bruce', 'Wayne', 'bruce.w@corp.com', 120000, 5, 'Chief Architect', ARRAY['Systems Design', 'Management']);

INSERT INTO projects (project_name, start_date, budget_allocated, status, department_id) VALUES ('Cloud Migration', '2023-01-01', 100000, 'active', 1);
INSERT INTO projects (project_name, start_date, budget_allocated, status, department_id) VALUES ('Global Launch', '2023-06-01', 50000, 'planned', 2);
INSERT INTO projects (project_name, start_date, budget_allocated, status, department_id) VALUES ('Quantum Research', '2024-01-01', 250000, 'active', 5);

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours) VALUES (1, 'Setup Cluster', '2023-02-01', 1, 40);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours) VALUES (1, 'Database Sharding', '2023-03-01', 2, 80);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours) VALUES (3, 'Calibrate Sensors', '2024-02-01', 4, 120);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Researcher');

INSERT INTO audit_logs (event_type, user_performed, affected_table) VALUES ('CREATE', 'admin', 'departments');
INSERT INTO audit_logs (event_type, user_performed, affected_table) VALUES ('CREATE', 'admin', 'employees');
INSERT INTO audit_logs (event_type, user_performed, affected_table) VALUES ('CREATE', 'admin', 'projects');
INSERT INTO audit_logs (event_type, user_performed, affected_table) VALUES ('CREATE', 'admin', 'project_tasks');
INSERT INTO audit_logs (event_type, user_performed, affected_table) VALUES ('CREATE', 'admin', 'project_assignments');

ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN head_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN country VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);