DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS inventory_audit;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    salary INT,
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE inventory_audit (
    audit_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    quantity INT,
    last_checked TIMESTAMP
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    asset_name VARCHAR(255),
    value INT
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    score INT,
    comments TEXT,
    reviewer_name VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_title VARCHAR(100)
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE system_logs ADD COLUMN severity_level INT;
ALTER TABLE inventory_audit ADD COLUMN warehouse_loc VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE employee_performance ADD COLUMN review_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_pct INT;
INSERT INTO departments (name, location, budget_code, internal_code) VALUES ('Engineering', 'Building A', 1001, 'ENG-01');
INSERT INTO departments (name, location, budget_code, internal_code) VALUES ('Marketing', 'Building B', 2002, 'MKT-01');
INSERT INTO employees (first_name, last_name, salary, hire_date) VALUES ('John', 'Doe', 75000, '2023-01-15');
INSERT INTO employees (first_name, last_name, salary, hire_date) VALUES ('Jane', 'Smith', 82000, '2022-05-20');
INSERT INTO projects (title, start_date, end_date, priority, budget_estimate) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 50000);
INSERT INTO projects (title, start_date, end_date, priority, budget_estimate) VALUES ('Brand Refresh', '2024-02-01', '2024-06-01', 2, 25000);
INSERT INTO project_tasks (project_id, description, status, estimated_hours) VALUES (1, 'Setup DB Cluster', 'In Progress', 40);
INSERT INTO project_tasks (project_id, description, status, estimated_hours) VALUES (1, 'Configure Networking', 'Pending', 20);
INSERT INTO project_tasks (project_id, description, status, estimated_hours) VALUES (2, 'Design Logos', 'Completed', 60);
INSERT INTO project_tasks (project_id, description, status, estimated_hours) VALUES (2, 'Update Website', 'Pending', 80);
INSERT INTO system_logs (event_type, severity_level, details) VALUES ('LOGIN', 1, 'System startup');
INSERT INTO system_logs (event_type, severity_level, details) VALUES ('ACCESS', 2, 'Unauthorized attempt');
INSERT INTO inventory_audit (item_name, quantity, warehouse_loc) VALUES ('Laptop', 50, 'Room 101');
INSERT INTO inventory_audit (item_name, quantity, warehouse_loc) VALUES ('Monitor', 100, 'Room 102');
INSERT INTO department_resources (department_id, asset_name, value, purchase_date) VALUES (1, 'Server Rack', 5000, '2023-03-01');
INSERT INTO department_resources (department_id, asset_name, value, purchase_date) VALUES (2, 'Printer', 1200, '2023-04-15');
INSERT INTO employee_performance (employee_id, score, comments, reviewer_name, review_date) VALUES (1, 90, 'Excellent performance', 'Manager A', '2024-01-10');
INSERT INTO employee_performance (employee_id, score, comments, reviewer_name, review_date) VALUES (2, 85, 'Good progress', 'Manager A', '2024-01-10');
INSERT INTO project_assignments (project_id, employee_id, role_title, allocation_pct) VALUES (1, 1, 'Lead Dev', 100);
INSERT INTO project_assignments (project_id, employee_id, role_title, allocation_pct) VALUES (2, 2, 'Designer', 50);