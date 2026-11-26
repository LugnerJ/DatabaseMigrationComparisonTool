DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_resources;
DROP TABLE IF EXISTS project_status_history;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_employee_id INT,
    FOREIGN KEY (lead_employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    title VARCHAR(500),
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE project_resources (
    resource_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    resource_name VARCHAR(255),
    cost_per_unit NUMERIC(15, 2),
    quantity INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE employee_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    role_description TEXT,
    hours_allocated INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_status_history (
    history_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    status_code VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_resources TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_status_history TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_resources TO data_analyst;
GRANT SELECT ON employee_assignments TO data_analyst;
GRANT SELECT ON project_status_history TO data_analyst;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level INT;
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE project_resources ADD COLUMN supplier_contact VARCHAR(255);
ALTER TABLE project_resources ADD COLUMN inventory_code VARCHAR(100);
ALTER TABLE project_resources ADD COLUMN delivery_date DATE;
ALTER TABLE employee_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_assignments ADD COLUMN bonus_potential NUMERIC(10, 2);
ALTER TABLE project_status_history ADD COLUMN remarks TEXT;
ALTER TABLE project_status_history ADD COLUMN automated_check BOOLEAN;
ALTER TABLE project_status_history ADD COLUMN verification_hash VARCHAR(64);
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 85000.00, 'ENG');
INSERT INTO projects (project_id, name, start_date, end_date, lead_employee_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (5001, 1, 'Architecture Design', 'Define cloud VPC topology', 1);
INSERT INTO project_resources (resource_id, project_id, resource_name, cost_per_unit, quantity) VALUES (9001, 1, 'Server Cluster', 12000.00, 2);
INSERT INTO employee_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (8001, 101, 1, 'Lead Architect', 160);
INSERT INTO project_status_history (history_id, project_id, status_code, updated_by) VALUES (7001, 1, 'PLANNED', 'admin');