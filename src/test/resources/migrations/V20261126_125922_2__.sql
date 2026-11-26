DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_worker;
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO app_user_admin;
GRANT employee_role TO app_user_worker;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT, UPDATE(is_completed, actual_hours, comments) ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 5000000.00, 'New York');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Human Resources', 1000000.00, 'San Francisco');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 105000.00);
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (10, 'Cloud Migration', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (11, 'Security Audit', 1, 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1001, 10, 'Setup VPC', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1002, 10, 'Migrate DB', 40);
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (500, 10, 101, 'Lead Engineer');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (501, 10, 102, 'Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage) VALUES (1, 10, 101, 50);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage) VALUES (2, 10, 102, 100);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE projects SET budget_allocation = 250000.00 WHERE project_id = 10;
UPDATE projects SET budget_allocation = 50000.00 WHERE project_id = 11;
UPDATE project_tasks SET difficulty_rating = 5 WHERE task_id = 1001;
UPDATE project_tasks SET difficulty_rating = 8 WHERE task_id = 1002;
UPDATE project_assignments SET approved_by = 'Admin' WHERE assignment_id = 1;
UPDATE project_assignments SET approved_by = 'Admin' WHERE assignment_id = 2;
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'Operations', 2000000.00, 'Chicago');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 3, 85000.00);
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (12, 'Warehouse Automation', 3, 'Not Started');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1003, 12, 'Vendor Analysis', 15);
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (502, 12, 103, 'Project Manager');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage) VALUES (3, 12, 103, 75);