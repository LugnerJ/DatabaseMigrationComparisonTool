DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building A', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 80000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 65000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 70000, 2);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Database Upgrade', '2023-06-01', 'Pending', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Configure VPC', 'Setup network rules', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB Cluster', 'Provision Postgres 16', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Backup Data', 'Export existing datasets', 2);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 2, 'Project Lead');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building D', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 120000.00);
INSERT INTO departments (name, location, budget) VALUES ('IT', 'Building A', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building F', 600000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Dave', 'Wilson', 'dave@company.com', 75000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Eve', 'Davis', 'eve@company.com', 90000, 4);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('AI Research', '2024-01-01', 'Planned', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Model Training', 'Train neural network', 1);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 3, 'Researcher');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Audit Logs', 'Verify security compliance', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Load Testing', 'Simulate heavy traffic', 3);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Office Move', '2024-05-01', 'Active', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (4, 'Pack Gear', 'Inventory equipment', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (4, 'Hire Movers', 'Contract professional team', 1);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 4, 'Coordinator');
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Frank', 'Miller', 'frank@company.com', 55000, 7);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Grace', 'Taylor', 'grace@company.com', 60000, 8);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Hank', 'Anderson', 'hank@company.com', 62000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Ivy', 'Thomas', 'ivy@company.com', 58000, 4);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jack', 'White', 'jack@company.com', 67000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Karen', 'Harris', 'karen@company.com', 72000, 2);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Legacy Sunset', '2024-08-01', 'Pending', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (5, 'Code Refactor', 'Remove dead code', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (5, 'Documentation', 'Update manuals', 4);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (5, 5, 'Consultant');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (6, 5, 'Documentation Lead');
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Data Cleaning', 'Format raw inputs', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Testing', 'Unit test components', 2);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (7, 1, 'Support');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (8, 2, 'Technician');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (9, 3, 'DevOps');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (10, 4, 'Admin');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (11, 5, 'Assistant');
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Leo', 'Martin', 'leo@company.com', 48000, 5);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Mia', 'Thompson', 'mia@company.com', 52000, 6);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Noah', 'Garcia', 'noah@company.com', 49000, 7);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Olivia', 'Martinez', 'olivia@company.com', 51000, 8);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Security Patch', '2024-09-01', 'Active', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (6, 'Scan Vulnerabilities', 'Run automated tools', 1);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (12, 6, 'Security Analyst');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (13, 6, 'Reporter');
INSERT INTO tasks (project_id, title, description, priority) VALUES (6, 'Deployment', 'Apply patches', 2);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (14, 6, 'Implementer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (15, 6, 'Observer');