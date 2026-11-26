DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    maintenance_date DATE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_resources TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON projects TO junior_analyst;
GRANT SELECT ON project_tasks TO junior_analyst;

INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 500000.00, 'New York', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 200000.00, 'San Francisco', '2021-05-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Davis', 'charlie@company.com', 65000);
INSERT INTO projects (department_id, title, priority, deadline, estimated_hours) VALUES (1, 'Cloud Migration', 1, '2025-12-31', 1200);
INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date) VALUES (1, 'Analyze Infrastructure', 1, 'In Progress', '2024-06-01');
INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date) VALUES (1, 'Setup Database', 2, 'Pending', '2024-07-01');
INSERT INTO department_resources (department_id, resource_name, quantity, maintenance_date) VALUES (1, 'Server Rack', 10, '2024-01-10');
INSERT INTO department_resources (department_id, resource_name, quantity, maintenance_date) VALUES (1, 'Workstation', 50, '2024-02-15');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Very good technical skills');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Database Administrator');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_override NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE employee_performance ADD COLUMN target_goals TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_logged_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_primary SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 0