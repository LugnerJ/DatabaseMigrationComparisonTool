DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    created_at TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO office_locations VALUES (1, 'New York', 'USA', 50, NOW());
INSERT INTO office_locations VALUES (2, 'London', 'UK', 30, NOW());
INSERT INTO office_locations VALUES (3, 'Berlin', 'Germany', 20, NOW());
INSERT INTO office_locations VALUES (4, 'Tokyo', 'Japan', 40, NOW());
INSERT INTO office_locations VALUES (5, 'Paris', 'France', 25, NOW());

INSERT INTO departments VALUES (101, 'Engineering', 500000.00, 1);
INSERT INTO departments VALUES (102, 'Sales', 300000.00, 2);
INSERT INTO departments VALUES (103, 'Marketing', 200000.00, 3);
INSERT INTO departments VALUES (104, 'HR', 150000.00, 4);
INSERT INTO departments VALUES (105, 'Finance', 400000.00, 5);

INSERT INTO employees VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 101);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-02-15', 101);
INSERT INTO employees VALUES (3, 'Bob', 'Johnson', 'bjohnson@corp.com', '2019-05-20', 102);
INSERT INTO employees VALUES (4, 'Alice', 'Williams', 'awilliams@corp.com', '2022-03-10', 103);
INSERT INTO employees VALUES (5, 'Charlie', 'Brown', 'cbrown@corp.com', '2023-01-05', 104);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects VALUES (2, 'AI Integration', '2024-02-01', '2025-02-01', 2);
INSERT INTO projects VALUES (3, 'Security Audit', '2024-03-01', '2024-06-01', 1);
INSERT INTO projects VALUES (4, 'Mobile App Redesign', '2024-04-01', '2024-10-01', 3);
INSERT INTO projects VALUES (5, 'Marketing Automation', '2024-05-01', '2024-11-01', 2);

INSERT INTO project_tasks VALUES (1, 1, 1, 'Analyze existing infra', 'Completed', '2024-02-01');
INSERT INTO project_tasks VALUES (2, 1, 2, 'Setup AWS environment', 'In Progress', '2024-05-01');
INSERT INTO project_tasks VALUES (3, 2, 1, 'Model training', 'In Progress', '2024-08-01');
INSERT INTO project_tasks VALUES (4, 3, 2, 'Vulnerability scan', 'Pending', '2024-05-15');
INSERT INTO project_tasks VALUES (5, 4, 4, 'UI mockup', 'In Progress', '2024-06-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(200);
ALTER TABLE office_locations ALTER COLUMN city SET DATA TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE office_locations ADD COLUMN is_headquarters BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_company VARCHAR(200);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN cafeteria_available BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(50);