DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    building_name VARCHAR(255),
    floor_number INTEGER,
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    email VARCHAR(255),
    is_active BOOLEAN
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_maintained TIMESTAMP
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    allocated_hours INTEGER
);
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code) VALUES (1, 'Tech Hub North', 3, 'New York', '10001');
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code) VALUES (2, 'Innovation Tower', 12, 'San Francisco', '94105');
INSERT INTO departments (department_id, name, budget, location_id) VALUES (1, 'Engineering', 500000.00, 1);
INSERT INTO departments (department_id, name, budget, location_id) VALUES (2, 'Operations', 300000.00, 2);
INSERT INTO employees (employee_id, first_name, last_name, department_id, hire_date, email, is_active) VALUES (101, 'Alice', 'Smith', 1, '2020-01-15', 'alice@company.com', TRUE);
INSERT INTO employees (employee_id, first_name, last_name, department_id, hire_date, email, is_active) VALUES (102, 'Bob', 'Johnson', 2, '2021-03-22', 'bob@company.com', TRUE);
INSERT INTO projects (project_id, title, start_date, end_date, status) VALUES (50, 'Database Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, title, start_date, end_date, status) VALUES (51, 'Network Overhaul', '2023-06-01', '2024-06-01', 'Planned');
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority, deadline) VALUES (1, 101, 'Refactor schema', 1, '2023-12-01 17:00:00');
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority, deadline) VALUES (2, 102, 'Procure servers', 2, '2023-10-15 09:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocated_hours) VALUES (1, 50, 101, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocated_hours) VALUES (2, 51, 102, 'Operations Manager', 80);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager_user;
GRANT SELECT ON office_locations TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON department_resources TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN security_code INTEGER;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN supplier VARCHAR(100);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(200);
ALTER TABLE office_locations ALTER COLUMN building_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employee_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(200);
ALTER TABLE department_resources ALTER COLUMN resource_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN status TO current_status;
ALTER TABLE departments RENAME COLUMN budget TO annual_budget;
ALTER TABLE office_locations RENAME COLUMN floor_number TO floor_level;
ALTER TABLE employee_tasks RENAME COLUMN priority TO task_priority;
ALTER TABLE project_assignments RENAME COLUMN allocated_hours TO total_hours;
ALTER TABLE department_resources RENAME COLUMN quantity TO stock_count;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE projects RENAME TO active_projects;
ALTER TABLE active_projects RENAME TO projects;
ALTER TABLE departments RENAME TO corporate_departments;
ALTER TABLE corporate_departments RENAME TO departments;
ALTER TABLE office_locations RENAME TO building_facilities;
ALTER TABLE building_facilities RENAME TO office_locations;
ALTER TABLE employee_tasks RENAME TO worker_duties;
ALTER TABLE worker_duties RENAME TO employee_tasks;
ALTER TABLE project_assignments RENAME TO assignment_records;
ALTER TABLE assignment_records RENAME TO project_assignments;
ALTER TABLE department_resources RENAME TO resource_inventory;
ALTER TABLE resource_inventory RENAME TO department_resources;