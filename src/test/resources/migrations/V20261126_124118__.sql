DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    description TEXT
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO manager_user;
GRANT analyst_role TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (5, 'Finance', 'Building E', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 95000.00, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 85000.00, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 60000.00, 2, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (104, 'Diana', 'Prince', 'diana@example.com', 75000.00, 3, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (105, 'Eve', 'Adams', 'eve@example.com', 80000.00, 4, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, dept_id, description) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 101, 1, 'Core platform development');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, dept_id, description) VALUES (2, 'Beta', '2023-03-01', '2024-03-01', 102, 1, 'Mobile integration');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, dept_id, description) VALUES (3, 'Gamma', '2023-06-01', '2023-09-01', 104, 3, 'Market outreach');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (1, 1, 'Prototype', '2023-04-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (2, 1, 'Beta Release', '2023-08-01', FALSE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (3, 2, 'Initial Design', '2023-05-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (4, 3, 'Campaign Launch', '2023-07-15', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 1, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (3, 2, 102, 'Frontend Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (4, 3, 104, 'Campaign Manager');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5, 3, 105, 'Sales Coordinator');
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'FIN-01' WHERE dept_id = 5;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;
UPDATE projects SET priority_level = 1, budget_estimate = 100000.00 WHERE project_id = 1;
UPDATE projects SET priority_level = 2, budget_estimate = 80000.00 WHERE project_id = 2;
UPDATE projects SET priority_level = 3, budget_estimate = 50000.00 WHERE project_id = 3;
UPDATE project_milestones SET complexity_score = 5 WHERE milestone_id = 1;
UPDATE project_milestones SET complexity_score = 8 WHERE milestone_id = 2;
UPDATE project_milestones SET complexity_score = 3 WHERE milestone_id = 3;
UPDATE project_milestones SET complexity_score = 4 WHERE milestone_id = 4;
UPDATE project_assignments SET hours_allocated = 160.00 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_allocated = 120.00 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_allocated = 200.00 WHERE assignment_id = 3;
UPDATE project_assignments SET hours_allocated = 80.00 WHERE assignment_id = 4;
UPDATE project_assignments SET hours_allocated = 60.00 WHERE assignment_id = 5;
ALTER TABLE departments RENAME COLUMN dept_location TO physical_address;
ALTER TABLE employees RENAME COLUMN hire_date TO employment_start_date;
ALTER TABLE projects RENAME COLUMN description TO full_details;
ALTER TABLE project_milestones RENAME COLUMN is_completed TO finished_status;
ALTER TABLE project_assignments RENAME COLUMN role_description TO task_title;
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage NUMERIC(5, 2);
UPDATE departments SET department_type = 'Technical' WHERE dept_id = 1;
UPDATE departments SET department_type = 'Administrative' WHERE dept_id = 2;
UPDATE departments SET department_type = 'Creative' WHERE dept_id = 3;
UPDATE departments SET department_type = 'Sales' WHERE dept_id = 4;
UPDATE departments SET department_type = 'Administrative' WHERE dept_id = 5;
UPDATE employees SET date_of_birth = '1990-01-01' WHERE emp_id = 101;
UPDATE employees SET date_of_birth = '1992-05-15' WHERE emp_id = 102;
UPDATE employees SET date_of_birth = '1985-08-20' WHERE emp_id = 103;
UPDATE employees SET date_of_birth = '1988-12-10' WHERE emp_id = 104;
UPDATE employees SET date_of_birth = '1995-03-30' WHERE emp_id = 105;
UPDATE projects SET client_name = 'Corp Alpha' WHERE project_id = 1;
UPDATE projects SET client_name = 'Corp Beta' WHERE project_id = 2;
UPDATE projects SET client_name = 'Agency Gamma' WHERE project_id = 3;
UPDATE project_milestones SET resource_requirements = 'Servers' WHERE milestone_id = 1;
UPDATE project_milestones SET resource_requirements = 'Devices' WHERE milestone_id = 2;
UPDATE project_milestones SET resource_requirements = 'Design Software' WHERE milestone_id = 3;
UPDATE project_milestones SET resource_requirements = 'Media Assets' WHERE milestone_id = 4;
UPDATE project_assignments SET completion_percentage = 100.00 WHERE assignment_id = 1;
UPDATE project_assignments SET completion_percentage = 50.00 WHERE assignment_id = 2;
UPDATE project_assignments SET completion_percentage = 75.00 WHERE assignment_id = 3;
UPDATE project_assignments SET completion_percentage = 90.00 WHERE assignment_id = 4;
UPDATE project_assignments SET completion_percentage = 20.00 WHERE assignment_id = 5;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE project_milestones ADD COLUMN lead_owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sub_task_count INTEGER;
UPDATE employees SET emergency_contact = 'John Doe', blood_type = 'O+' WHERE emp_id = 101;
UPDATE employees SET emergency_contact = 'Jane Doe', blood_type = 'A-' WHERE emp_id = 102;
UPDATE employees SET emergency_contact = 'Jack Doe', blood_type = 'B+' WHERE emp_id = 103;
UPDATE employees SET emergency_contact = 'Jill Doe', blood_type = 'AB+' WHERE emp_id = 104;
UPDATE employees SET emergency_contact = 'Jim Doe', blood_type = 'O-' WHERE emp_id = 105;
UPDATE projects SET risk_rating = 1, project_tags = 'Cloud, SaaS' WHERE project_id = 1;
UPDATE projects SET risk_rating = 2, project_tags = 'Mobile, App' WHERE project_id = 2;
UPDATE projects SET risk_rating = 3, project_tags = 'Marketing, SEO' WHERE project_id = 3;
UPDATE project_milestones SET lead_owner_id = 101 WHERE milestone_id = 1;
UPDATE project_milestones SET lead_owner_id = 101 WHERE milestone_id = 2;
UPDATE project_milestones SET lead_owner_id = 102 WHERE milestone_id = 3;
UPDATE project_milestones SET lead_owner_id = 104 WHERE milestone_id = 4;
UPDATE project_assignments SET sub_task_count = 10 WHERE assignment_id = 1;
UPDATE project_assignments SET sub_task_count = 5 WHERE assignment_id = 2;
UPDATE project_assignments SET sub_task_count = 8 WHERE assignment_id = 3;
UPDATE project_assignments SET sub_task_count = 12 WHERE assignment_id = 4;
UPDATE project_assignments SET sub_task_count = 3 WHERE assignment_id = 5;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN due_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0.00