DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, '2020-02-20');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2021-03-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('David', 'Davis', 'david@company.com', 3, 75000, '2021-04-05');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Eve', 'Evans', 'eve@company.com', 4, 80000, '2022-05-12');

INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Project Alpha', 'Development of new API', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Project Beta', 'Marketing campaign', '2023-02-01', '2023-06-01', 'Active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Project Gamma', 'Internal audit', '2023-03-01', '2023-09-01', 'Planned');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Project Delta', 'Customer outreach', '2023-04-01', '2023-10-01', 'Active');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Project Epsilon', 'Research initiative', '2023-05-01', '2024-05-01', 'Active');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'API Implementation', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Social Media Ads', 1, 4);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (3, 'Compliance Review', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (4, 'Phone Campaign', 2, 5);

INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Senior Developer', 140);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 3, 'HR Auditor', 80);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (4, 2, 'Campaign Lead', 120);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (5, 4, 'Sales Associate', 100);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

UPDATE departments SET contact_email = 'eng@corp.com', office_number = 'A101' WHERE name = 'Engineering';
UPDATE departments SET contact_email = 'hr@corp.com', office_number = 'B101' WHERE name = 'Human Resources';
UPDATE departments SET contact_email = 'mkt@corp.com', office_number = 'C101' WHERE name = 'Marketing';
UPDATE departments SET contact_email = 'sales@corp.com', office_number = 'D101' WHERE name = 'Sales';
UPDATE departments SET contact_email = 'res@corp.com', office_number = 'E101' WHERE name = 'Research';

UPDATE projects SET priority_level = 5, progress_percentage = 25 WHERE status = 'Active';
UPDATE projects SET priority_level = 2, progress_percentage = 0 WHERE status = 'Planned';

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE priority = 3;

UPDATE project_assignments SET performance_rating = 5 WHERE employee_id = 1;
UPDATE project_assignments SET performance_rating = 4 WHERE employee_id = 2;
UPDATE project_assignments SET performance_rating = 3 WHERE employee_id = 3;
UPDATE project_assignments SET performance_rating = 4 WHERE employee_id = 4;
UPDATE project_assignments SET performance_rating = 5 WHERE employee_id = 5;

ALTER TABLE employees ADD COLUMN location_code INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;