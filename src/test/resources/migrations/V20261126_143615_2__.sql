DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT SELECT ON audit_logs TO report_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Seattle', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000, 'Marketer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 70000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Edward', 'Norton', 'ed@company.com', 4, 80000, 'Sales Exec');

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Moving infra to cloud', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Ad Campaign', 'Q3 Social media reach', '2023-04-01', 3, 'Planning');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('HR Portal', 'New employee dashboard', '2023-02-15', 4, 'Completed');

INSERT INTO tasks (project_id, name, assigned_to, priority, deadline) VALUES (1, 'Define architecture', 1, 1, '2023-02-01 17:00:00');
INSERT INTO tasks (project_id, name, assigned_to, priority, deadline) VALUES (1, 'Provision Servers', 2, 2, '2023-03-01 17:00:00');
INSERT INTO tasks (project_id, name, assigned_to, priority, deadline) VALUES (2, 'Design Banners', 3, 3, '2023-05-01 12:00:00');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Technical Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Marketing Lead');

INSERT INTO audit_logs (event_type, entity_name, details) VALUES ('INSERT', 'employees', 'Added new employee Alice Smith');
INSERT INTO audit_logs (event_type, entity_name, details) VALUES ('INSERT', 'projects', 'Created project Cloud Migration');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE audit_logs ADD COLUMN user_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);