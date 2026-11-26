DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_details(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    hours_allocated INTEGER,
    role_description VARCHAR(200)
);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO employee_details (emp_id, dept_id, full_name, email, salary, job_title) VALUES (101, 1, 'Alice Smith', 'alice@company.com', 95000, 'Senior Developer');
INSERT INTO employee_details (emp_id, dept_id, full_name, email, salary, job_title) VALUES (102, 1, 'Bob Jones', 'bob@company.com', 85000, 'DevOps Engineer');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 5, 'In Progress', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, is_completed) VALUES (5001, 1, 'Setup Kubernetes Cluster', 102, '2023-06-01', 8, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, is_completed) VALUES (5002, 1, 'Refactor Legacy Auth', 101, '2023-08-15', 9, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, hours_allocated, role_description) VALUES (1, 1, 101, 40, 'Project Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, hours_allocated, role_description) VALUES (2, 1, 102, 40, 'Cloud Specialist');
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_tag VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN certification_required BOOLEAN;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 2;
UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET budget_estimate = 120000.00 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 200 WHERE task_id = 5002;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 1;
UPDATE project_assignments SET skill_level = 4 WHERE assignment_id = 2;
COMMENT ON TABLE departments IS 'Organizational structure data';
COMMENT ON TABLE employee_details IS 'Employee profiles and job details';
COMMENT ON TABLE projects IS 'Active and historical project tracking';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for projects';
COMMENT ON TABLE project_assignments IS 'Resource allocation mapping';
SELECT count(*) FROM departments;
SELECT count(*) FROM employee_details;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;