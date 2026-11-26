DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS admin_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    priority_level INTEGER,
    description TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    start_date DATE,
    end_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_role VARCHAR(100),
    hours_allocated INTEGER
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON project_categories TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'San Francisco', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2022-01-10', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2, '2021-03-15', 75000.00, TRUE);
INSERT INTO project_categories VALUES (1, 'Infrastructure', 1, 'Core network maintenance');
INSERT INTO project_categories VALUES (2, 'Promotion', 2, 'Marketing campaigns');
INSERT INTO projects VALUES (501, 'Data Migration', 1, '2023-01-01', '2023-12-31', 2000);
INSERT INTO projects VALUES (502, 'Brand Awareness', 2, '2023-02-01', '2023-11-30', 1500);
INSERT INTO tasks VALUES (1001, 501, 'Setup DB Cluster', 101, 'In Progress', '2023-06-01 10:00:00');
INSERT INTO tasks VALUES (1002, 502, 'Social Media Blast', 102, 'Pending', '2023-07-01 09:00:00');
INSERT INTO project_assignments VALUES (1, 101, 501, 'Lead Architect', 500);
INSERT INTO project_assignments VALUES (2, 102, 502, 'Campaign Manager', 300);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_categories ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_categories ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN assignment_role SET DATA TYPE VARCHAR(200);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0202' WHERE employee_id = 102;
UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 501;
UPDATE projects SET client_name = 'Beta Corp' WHERE project_id = 502;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1001;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 1002;
UPDATE departments SET internal_code = 'ENG-001' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE department_id = 2;
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 2);
INSERT INTO projects (project_id, project_name, category_id) VALUES (503, 'Cloud Storage', 1);
INSERT INTO projects (project_id, project_name, category_id) VALUES (504, 'SEO Cleanup', 2);
INSERT INTO tasks (task_id, project_id, task_description) VALUES (1003, 503, 'Deploy S3 buckets');
INSERT INTO tasks (task_id, project_id, task_description) VALUES (1004, 504, 'Keyword research');
INSERT INTO project_assignments (assignment_id, employee_id, project_id) VALUES (3, 103, 503);
INSERT INTO project_assignments (assignment_id, employee_id, project_id) VALUES (4, 104, 504);