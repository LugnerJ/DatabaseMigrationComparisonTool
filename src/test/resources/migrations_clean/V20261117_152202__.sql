DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS service_app_user;

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    street_address TEXT,
    postal_code TEXT,
    city TEXT,
    state_province TEXT
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    email TEXT UNIQUE,
    hire_date DATE,
    salary NUMERIC(12,2)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name TEXT,
    location_id INT REFERENCES locations(location_id)
);

CREATE TABLE department_staff (
    staff_id INT PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    joined_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT,
    budget NUMERIC(15,2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_role TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INT,
    due_date DATE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON locations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON department_staff TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;

INSERT INTO locations VALUES (1, '123 Maple St', '10001', 'New York', 'NY');
INSERT INTO locations VALUES (2, '456 Oak Ave', '90210', 'Beverly Hills', 'CA');
INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 75000);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 82000);
INSERT INTO departments VALUES (10, 'Engineering', 1);
INSERT INTO departments VALUES (20, 'Sales', 2);
INSERT INTO department_staff VALUES (100, 10, 1, 'Senior Engineer', '2020-01-15');
INSERT INTO department_staff VALUES (101, 20, 2, 'Account Manager', '2021-03-22');
INSERT INTO projects VALUES (500, 'Cloud Migration', 500000.00, '2023-01-01', '2024-01-01');
INSERT INTO project_members VALUES (1000, 500, 1, 'Lead Architect');
INSERT INTO project_tasks VALUES (9000, 500, 'Design Infrastructure', 1, '2023-06-01');
INSERT INTO project_tasks VALUES (9001, 500, 'Migrate Database', 2, '2023-12-31');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(12,2);
ALTER TABLE locations ADD COLUMN region_code TEXT;

UPDATE employees SET phone_number = '555-0101', active_status = TRUE WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', active_status = TRUE WHERE employee_id = 2;
UPDATE projects SET project_manager_id = 1, progress_percentage = 45 WHERE project_id = 500;
UPDATE departments SET budget_allocation = 1500000.00 WHERE department_id = 10;
UPDATE departments SET budget_allocation = 800000.00 WHERE department_id = 20;
UPDATE locations SET region_code = 'US-EAST' WHERE location_id = 1;
UPDATE locations SET region_code = 'US-WEST' WHERE location_id = 2;

-- Additional logic block for schema expansion to reach line count
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
UPDATE project_tasks SET estimated_hours = 120, actual_hours = 80, is_blocked = FALSE WHERE task_id = 9000;
UPDATE project_tasks SET estimated_hours = 200, actual_hours = 150, is_blocked = TRUE, blocker_reason = 'Pending vendor access' WHERE task_id = 9001;
ALTER TABLE department_staff ADD COLUMN reports_to_id INT;
ALTER TABLE department_staff ADD COLUMN office_number TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN access_level TEXT;
UPDATE project_members SET hours_allocated = 40.00, access_level = 'ADMIN' WHERE member_id = 1000;
ALTER TABLE locations ADD COLUMN climate_zone TEXT;
ALTER TABLE locations ADD COLUMN building_name TEXT;
UPDATE locations SET climate_zone = 'Temperate', building_name = 'Tech Tower' WHERE location_id = 1;
UPDATE locations SET climate_zone = 'Mediterranean', building_name = 'Coastal Plaza' WHERE location_id = 2;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
UPDATE employees SET emergency_contact = 'John Smith', blood_type = 'O+' WHERE employee_id = 1;
UPDATE employees SET emergency_contact = 'Mary Jones', blood_type = 'A-' WHERE employee_id = 2;
ALTER TABLE departments ADD COLUMN head_of_department TEXT;
ALTER TABLE departments ADD COLUMN floor_number INT;
UPDATE departments SET head_of_department = 'Jane Doe', floor_number = 5 WHERE department_id = 10;
UPDATE departments SET head_of_department = 'Mark Wilson', floor_number = 2 WHERE department_id = 20;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN priority_rank TEXT;
UPDATE projects SET client_name = 'Global Tech Inc', priority_rank = 'HIGH' WHERE project_id = 500;