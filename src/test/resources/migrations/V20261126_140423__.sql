DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_event VARCHAR(255),
    performed_by VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO projects (proj_name, priority, manager_id) VALUES ('Migration A', 1, 1);
INSERT INTO projects (proj_name, priority, manager_id) VALUES ('Database Upgrade', 2, 2);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Schema Creation', 1, 10);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Data Loading', 2, 20);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Backup', 1, 5);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Patching', 2, 15);
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Database Migration Initialized', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Tables Created', 'admin');

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'HR01' WHERE dept_name = 'HR';
UPDATE projects SET status = 'in_progress' WHERE proj_name = 'Migration A';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane.smith@corp.com';
UPDATE audit_logs SET severity_level = 'INFO';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP;

-- Extension of schema complexity
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);

-- Final logic cleanup
UPDATE departments SET region = 'North America';
UPDATE employees SET performance_rating = 4.5;
UPDATE project_tasks SET priority_level = 'High' WHERE estimated_hours > 15;
UPDATE project_tasks SET priority_level = 'Low' WHERE estimated_hours <= 15;
UPDATE projects SET budget_estimate = 100000.00;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;