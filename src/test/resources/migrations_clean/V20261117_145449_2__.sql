DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status_flag INTEGER,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(500),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocation_percentage INTEGER
);
CREATE ROLE manager_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;
GRANT manager_role TO intern_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-NY', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 'US-CA', 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'HR', 'UK-LDN', 100000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 85000, '2021-03-22');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', 70000, '2022-07-01');
INSERT INTO projects (project_id, project_name, start_date, end_date, status_flag, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status_flag, priority_level) VALUES (502, 'Brand Overhaul', '2023-06-01', '2024-06-01', 0, 2);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours, actual_hours) VALUES (1001, 501, 101, 'Setup VPC', 'Configure private cloud networking.', 40, 35);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours, actual_hours) VALUES (1002, 501, 102, 'Deploy DB', 'Migration of database cluster.', 80, 85);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours, actual_hours) VALUES (1003, 502, 103, 'Logo Redesign', 'Update vector files.', 20, 18);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (5001, 1001, 101, 'VPC complete.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (5002, 1002, 102, 'Database migration in progress.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (9001, 501, 101, 'Lead Architect', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (9002, 501, 102, 'DevOps Engineer', 80);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (9003, 502, 103, 'Graphic Designer', 50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT '';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT '';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100) DEFAULT '';
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255) DEFAULT '';
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255) DEFAULT '';
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20) DEFAULT '';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255) DEFAULT '';
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2) DEFAULT 0;
UPDATE employees SET middle_name = 'A' WHERE emp_id = 101;
UPDATE projects SET project_code = 'CLOUD-2023', manager_id = 101 WHERE project_id = 501;
UPDATE projects SET project_code = 'BRAND-2023', manager_id = 103 WHERE project_id = 502;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (4, 'Sales', 'US-TX', 300000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (5, 'Legal', 'US-DC', 150000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, middle_name, phone_number, office_building, personal_email, emergency_contact) VALUES (104, 4, 'David', 'Miller', 'david@company.com', 75000, '2023-01-10', 'B', '555-0101', 'Building A', 'david@mail.com', 'Jane Miller');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, middle_name, phone_number, office_building, personal_email, emergency_contact) VALUES (105, 5, 'Eve', 'Davis', 'eve@company.com', 120000, '2023-02-20', 'C', '555-0102', 'Building B', 'eve@mail.com', 'Mark Davis');
UPDATE tasks SET description = 'Full migration of the infrastructure' WHERE task_id = 1001;
UPDATE tasks SET description = 'Optimizing indexes for performance' WHERE task_id = 1002;
UPDATE tasks SET description = 'Refreshing vector art for mobile' WHERE task_id = 1003;
UPDATE project_assignments SET allocation_percentage = 90 WHERE assignment_id = 9001;
UPDATE project_assignments SET allocation_percentage = 70 WHERE assignment_id = 9002;
UPDATE project_assignments SET allocation_percentage = 40 WHERE assignment_id = 9003;
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours, actual_hours) VALUES (1004, 501, 104, 'Legal review', 'Contract review', 10, 5);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours, actual_hours) VALUES (1005, 502, 105, 'Terms update', 'Updating legal terms', 15, 10);
COMMIT;