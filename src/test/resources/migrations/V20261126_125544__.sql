DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    zip_code VARCHAR(10),
    emergency_contact VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    role VARCHAR(100)
);
INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'San Francisco', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Chicago', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@example.com', '2020-01-15', 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 2);
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 'r.brown@example.com', '2019-11-05', 1);
INSERT INTO employee_details VALUES (1, 101, '555-0101', '123 Maple St', NULL, '10001', 'Alice Doe');
INSERT INTO employee_details VALUES (2, 102, '555-0202', '456 Oak Ave', 'Apt 4B', '94105', 'Bob Smith');
INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-06-01', '2024-06-01', 'Active');
INSERT INTO projects VALUES (11, 'Brand Refresh', '2023-09-15', '2024-03-15', 'Planning');
INSERT INTO project_tasks VALUES (1001, 10, 'Database Schema Redesign', 'Update schema for cloud scalability', 1, 40);
INSERT INTO project_tasks VALUES (1002, 10, 'API Authentication', 'Implement OAuth2 flows', 2, 80);
INSERT INTO project_tasks VALUES (1003, 11, 'Logo Concept', 'Create new company logo iterations', 1, 20);
INSERT INTO project_assignments VALUES (501, 101, 1001, '2023-06-05', 'Lead Architect');
INSERT INTO project_assignments VALUES (502, 103, 1002, '2023-06-10', 'Backend Developer');
INSERT INTO project_assignments VALUES (503, 102, 1003, '2023-09-20', 'Design Lead');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
GRANT SELECT ON departments TO application_user;
GRANT SELECT ON employees TO application_user;
GRANT SELECT ON employee_details TO application_user;
GRANT SELECT ON projects TO application_user;
GRANT SELECT ON project_tasks TO application_user;
GRANT SELECT ON project_assignments TO application_user;
GRANT INSERT ON projects TO application_user;
GRANT INSERT ON project_tasks TO application_user;
GRANT UPDATE ON projects TO application_user;
GRANT UPDATE ON employees TO application_user;