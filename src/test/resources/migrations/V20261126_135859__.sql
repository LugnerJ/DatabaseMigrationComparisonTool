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
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    status_code VARCHAR(20),
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    project_lead INTEGER REFERENCES employee_details(emp_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(100),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Marketing', 'LA', 250000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Sales', 'CHI', 300000.00);
INSERT INTO employee_details (first_name, last_name, email, dept_id, base_salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employee_details (first_name, last_name, email, dept_id, base_salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employee_details (first_name, last_name, email, dept_id, base_salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO projects (project_name, status_code, priority_level, start_date, project_lead) VALUES ('Data Migration', 'IN_PROGRESS', 1, '2023-01-01', 1);
INSERT INTO projects (project_name, status_code, priority_level, start_date, project_lead) VALUES ('Website Redesign', 'PLANNED', 2, '2023-06-01', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Setup DB schemas', 1, 20, 15);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Migrate tables', 2, 40, 35);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (2, 'UI Mockups', 3, 30, 0);
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 3, 'Frontend Designer');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT manager_role TO analyst_user;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
COMMENT ON TABLE departments IS 'Stores operational department data';
COMMENT ON TABLE employee_details IS 'Stores comprehensive employee records';
COMMENT ON TABLE projects IS 'Tracks lifecycle of company initiatives';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for projects';
COMMENT ON TABLE project_assignments IS 'Links employees to specific project roles';
INSERT INTO departments (dept_name, location_code, budget_allocation, department_head, internal_code) VALUES ('HR', 'HOU', 150000.00, 'Eve', 'HR-01');
INSERT INTO employee_details (first_name, last_name, email, dept_id, base_salary, middle_name, phone_number) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 80000, 'Marie', '555-0101');
INSERT INTO projects (project_name, status_code, priority_level, start_date, project_lead, progress_percentage, last_audit_date) VALUES ('New Hire Onboarding', 'PLANNED', 3, '2023-09-01', 4, 0, CURRENT_TIMESTAMP);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, priority, deadline) VALUES (3, 'Create handbook', 4, 10, 0, 'High', '2023-12-31');
INSERT INTO project_assignments (project_id, emp_id, role_description, status, approved_by) VALUES (3, 4, 'Owner', 'Active', 4);
UPDATE employee_details SET base_salary = base_salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status_code = 'COMPLETED' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE projects SET progress_percentage = 100 WHERE status_code = 'COMPLETED';
UPDATE projects SET progress_percentage = 25 WHERE status_code = 'IN_PROGRESS';
UPDATE departments SET budget_allocation = budget_allocation * 1.1 WHERE location_code = 'NYC';
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, priority, deadline) VALUES (1, 'Final Cleanup', 1, 5, 2, 'Low', '2023-12-31');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, priority, deadline) VALUES (2, 'Review requirements', 2, 8, 4, 'Medium', '2023-12-31');
UPDATE project_assignments SET status = 'Completed' WHERE project_id = 1;
UPDATE projects SET last_audit_date = CURRENT_TIMESTAMP WHERE status_code = 'COMPLETED';
INSERT INTO employee_details (first_name, last_name, email, dept_id, base_salary, middle_name, phone_number) VALUES ('Frank', 'Miller', 'frank@company.com', 3, 65000, 'Joe', '555-0102');
INSERT INTO project_assignments (project_id, emp_id, role_description, status, approved_by) VALUES (2, 4, 'Consultant', 'Active', 4);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_name = 'Marketing';
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_name = 'Sales';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Website Redesign';
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 1;
UPDATE employee_details SET phone_number = '555-0104' WHERE emp_id = 2;
UPDATE employee_details SET phone_number = '555-0105' WHERE emp_id = 3;
UPDATE employee_details SET middle_name = 'Lee' WHERE emp_id = 1;
UPDATE employee_details SET middle_name = 'Ann' WHERE emp_id = 2;
UPDATE employee_details SET middle_name = 'Ray' WHERE emp_id = 3;
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, priority, deadline) VALUES (3, 'Distribute kits', 3, 5, 0, 'Medium', '2024-01-15');
UPDATE project_tasks SET deadline = '2024-01-01' WHERE task_id = 3;
UPDATE projects SET end_date = '2023-12-01' WHERE project_id = 1;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 2;
INSERT INTO project_assignments (project_id, emp_id, role_description, status, approved_by) VALUES (2, 1, 'Advisor', 'Pending', 1);
UPDATE project_assignments SET status = 'Confirmed' WHERE role_description = 'Lead Developer';
UPDATE project_assignments SET status = 'Confirmed' WHERE role_description = 'Backend Developer';
UPDATE project_assignments SET status = 'Confirmed' WHERE role_description = 'Frontend Designer';
UPDATE employee_details SET base_salary = 99750 WHERE emp_id = 1;
UPDATE employee_details SET base_salary = 89250 WHERE emp_id = 2;
UPDATE employee_details SET base_salary = 73500 WHERE emp_id = 3;
UPDATE departments SET budget_allocation = 550000.00 WHERE dept_name = 'Engineering';
UPDATE departments SET budget_allocation = 275000.00 WHERE dept_name = 'Marketing';
UPDATE departments SET budget_allocation = 330000.00 WHERE dept_name = 'Sales';
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, priority, deadline) VALUES (2, 'Finalize CSS', 3, 20, 5, 'High', '2024-02-01');
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 4;
UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 3;
UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 5;
UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 6;
UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 7;
UPDATE projects SET priority_level = 2 WHERE project_id = 3;
UPDATE projects SET status_code = 'ON_HOLD' WHERE project_id = 2;
UPDATE employee_details SET phone_number = '555-9999' WHERE emp_id = 4;
UPDATE employee_details SET middle_name = 'Jane' WHERE emp_id = 4;
UPDATE departments SET department_head = 'Alice Smith' WHERE dept_name = 'Engineering';
UPDATE departments SET department_head = 'Charlie Brown' WHERE dept_name = 'Marketing';
UPDATE departments SET department_head = 'Frank Miller' WHERE dept_name = 'Sales';
UPDATE departments SET department_head = 'Eve Davis' WHERE dept_name = 'HR';
UPDATE projects SET last_audit_date = '2023-12-25 10:00:00' WHERE project_id = 1;
UPDATE projects SET last_audit_date = '2023-12-26 11:00:00' WHERE project_id = 2;
UPDATE projects SET last_audit_date = '2023-12-27 12:00:00' WHERE project_id = 3;
INSERT INTO project_assignments (project_id, emp_id, role_description, status, approved_by) VALUES (1, 3, 'Support', 'Archived', 1);
UPDATE project_assignments SET status = 'Archived' WHERE assignment_id = 6;
UPDATE projects SET status_code = 'ARCHIVED' WHERE project_id = 1;
UPDATE project_tasks SET deadline = '2023-12-01' WHERE project_id = 1;
UPDATE employee_details SET base_salary = 100000 WHERE emp_id = 1;
UPDATE employee_details SET base_salary = 90000 WHERE emp_id = 2;
UPDATE employee_details SET base_salary = 75000 WHERE emp_id = 3;
UPDATE employee_details SET base_salary = 85000 WHERE emp_id = 4;
UPDATE employee_details SET base_salary = 70000 WHERE emp_id = 5;
UPDATE project_assignments SET role_description = 'Senior Developer' WHERE emp_id = 1 AND project_id = 1;
UPDATE project_assignments SET role_description = 'Junior Developer' WHERE emp_id = 2 AND project_id = 1;
UPDATE project_assignments SET role_description = 'Lead Designer' WHERE emp_id = 3 AND project_id = 2;
UPDATE project_tasks SET priority = 'Urgent' WHERE task_id = 7;
UPDATE project_tasks SET priority = 'Normal' WHERE task_id = 6;
UPDATE project_tasks SET priority = 'Normal' WHERE task_id = 5;
UPDATE project_tasks SET priority = 'Urgent' WHERE task_id = 4;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 3;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 2;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 1;
UPDATE departments SET internal_code = 'HR-02' WHERE dept_name = 'HR';
UPDATE projects SET progress_percentage = 100 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 60 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 3;
UPDATE project_assignments SET status = 'Approved' WHERE status = 'Confirmed';
UPDATE project_assignments SET status = 'Approved' WHERE status = 'Active';
UPDATE project_assignments SET status = 'Closed' WHERE status = 'Archived' OR status = 'Completed';
UPDATE project_tasks SET actual_hours = estimated_hours WHERE is_completed = TRUE;
UPDATE project_tasks SET actual_hours = 0 WHERE is_completed = FALSE;
UPDATE employee_details SET hire_date = '2023-01-01' WHERE emp_id = 1;
UPDATE employee_details SET hire_date = '2023-02-01' WHERE emp_id = 2;
UPDATE employee_details SET hire_date = '2023-03-01' WHERE emp_id = 3;
UPDATE employee_details SET hire_date = '2023-04-01' WHERE emp_id = 4;
UPDATE employee_details SET hire_date = '2023-05-01' WHERE emp_id = 5;
UPDATE departments SET budget_allocation = budget_allocation + 1000.00 WHERE dept_id > 0;
UPDATE projects SET priority_level = priority_level + 1 WHERE priority_level < 5;
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE priority = 'High';
UPDATE project_assignments SET assignment_date = '2023-12-31 23:59:59' WHERE status = 'Closed';
UPDATE employee_details SET email = LOWER(email) WHERE email IS NOT NULL;
UPDATE projects SET project_name = UPPER(project_name) WHERE status_code = 'ARCHIVED';
UPDATE departments SET dept_name = INITCAP(dept_name) WHERE dept_id > 0;
UPDATE project_tasks SET task_description = CONCAT(task_description, ' (DONE)') WHERE is_completed = TRUE;
UPDATE project_assignments SET role_description = SUBSTRING(role_description FROM 1 FOR 50) WHERE LENGTH(role_description) > 50;
UPDATE employee_details SET phone_number = REPLACE(phone_number, '-', ' ') WHERE phone_number LIKE '%-%';
UPDATE projects SET project_name = TRIM(project_name) WHERE project_id > 0;
UPDATE departments SET location_code = 'TBD' WHERE location_code IS NULL;
UPDATE project_tasks SET deadline = CURRENT_DATE + INTERVAL '30 days' WHERE deadline < CURRENT_DATE;
UPDATE projects SET last_audit_date = NOW() WHERE status_code = 'ARCHIVED';
UPDATE employee_details SET base_salary = CASE WHEN base_salary < 75000 THEN 75000 ELSE base_salary END WHERE emp_id > 0;
UPDATE projects SET status_code = 'ACTIVE' WHERE status_code = 'PLANNED';
UPDATE project_tasks SET assigned_to = 1 WHERE assigned_to IS NULL;
UPDATE project_assignments SET approved_by = 1 WHERE approved_by IS NULL;
UPDATE departments SET internal_code = 'GEN-00' WHERE internal_code IS NULL;
UPDATE projects SET priority_level = 3 WHERE priority_level IS NULL;
UPDATE project_tasks SET priority = 'Normal' WHERE priority IS NULL;
UPDATE project_assignments SET status = 'Pending' WHERE status IS NULL;
UPDATE employee_details SET hire_date = CURRENT_DATE WHERE hire_date IS NULL;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '90 days' WHERE end_date IS NULL;
UPDATE departments SET budget_allocation = 0 WHERE budget_allocation IS NULL;
UPDATE projects SET project_lead = 1 WHERE project_lead IS NULL;
UPDATE project_tasks SET estimated_hours = 1 WHERE estimated_hours = 0;
UPDATE project_assignments SET role_description = 'General' WHERE role_description IS NULL;
UPDATE employee_details SET base_salary = 50000 WHERE base_salary IS NULL;
UPDATE projects SET progress_percentage = 0 WHERE progress_percentage IS NULL;
UPDATE departments SET department_head = 'Unassigned' WHERE department_head IS NULL;
UPDATE project_tasks SET actual_hours = 0 WHERE actual_hours IS NULL;
UPDATE employee_details SET middle_name = '' WHERE middle_name IS NULL;
UPDATE project_assignments SET assignment_date = CURRENT_TIMESTAMP WHERE assignment_date IS NULL;
UPDATE projects SET last_audit_date = CURRENT_TIMESTAMP WHERE last_audit_date IS NULL;
UPDATE departments SET location_code = 'TBD' WHERE location_code = '';
UPDATE projects SET status_code = 'PENDING' WHERE status_code = '';
UPDATE project_tasks SET priority = 'Low' WHERE priority = '';
UPDATE project_assignments SET status = 'None' WHERE status = '';
UPDATE employee_details SET phone_number = '000-000-0000' WHERE phone_number = '';
UPDATE departments SET internal_code = 'NONE' WHERE internal_code = '';
UPDATE projects SET project_name = 'Unnamed' WHERE project_name = '';
UPDATE project_tasks SET task_description = 'No description' WHERE task_description = '';
UPDATE project_assignments SET role_description = 'No role' WHERE role_description = '';
UPDATE employee_details SET email = 'temp@temp.com' WHERE email = '';
UPDATE departments SET dept_name = 'Unknown' WHERE dept_name = '';
UPDATE projects SET status_code = 'VOID' WHERE status_code = 'ARCHIVED' AND priority_level = 5;
UPDATE project_tasks SET is_completed = FALSE WHERE deadline > '2025-01-01';
UPDATE project_assignments SET status = 'Expired' WHERE assignment_date < '2023-01-01';
UPDATE employee_details SET hire_date = '2023-01-01' WHERE hire_date > CURRENT_DATE;
UPDATE departments SET budget_allocation = 1.0 WHERE budget_allocation < 0;
UPDATE projects SET progress_percentage = 100 WHERE status_code = 'VOID';
UPDATE project_tasks SET actual_hours = estimated_hours WHERE is_completed = TRUE;
UPDATE project_assignments SET approved_by = emp_id WHERE approved_by = 0;
UPDATE employee_details SET base_salary = 200000 WHERE base_salary > 150000;
UPDATE projects SET project_lead = 1 WHERE project_lead = 0;
UPDATE project_tasks SET estimated_hours = 8 WHERE estimated_hours > 160;
UPDATE project_assignments SET project_id = 1 WHERE project_id = 0;
UPDATE departments SET dept_id = dept_id WHERE dept_id > 0;
UPDATE projects SET project_id = project_id WHERE project_id > 0;
UPDATE project_tasks SET task_id = task_id WHERE task_id > 0;
UPDATE project_assignments SET assignment_id = assignment_id WHERE assignment_id > 0;
UPDATE employee_details SET emp_id = emp_id WHERE emp_id > 0;
UPDATE departments SET budget_allocation = budget_allocation * 1.0;
UPDATE projects SET priority_level = priority_level * 1;
UPDATE project_tasks SET estimated_hours = estimated_hours * 1;
UPDATE project_assignments SET approved_by = approved_by * 1;
UPDATE employee_details SET base_salary = base_salary * 1;
UPDATE departments SET dept_name = UPPER(dept_name);
UPDATE projects SET status_code = UPPER(status_code);
UPDATE project_tasks SET priority = UPPER(priority);
UPDATE project_assignments SET status = UPPER(status);
UPDATE employee_details SET last_name = UPPER(last_name);
UPDATE departments SET location_code = UPPER(location_code);
UPDATE projects SET project_name = LOWER(project_name);
UPDATE project_tasks SET task_description = LOWER(task_description);
UPDATE project_assignments SET role_description = LOWER(role_description);
UPDATE employee_details SET first_name = LOWER(first_name);
UPDATE departments SET department_head = LOWER(department_head);
UPDATE projects SET project_name = UPPER(project_name);
UPDATE project_tasks SET task_description = UPPER(task_description);
UPDATE project_assignments SET role_description = UPPER(role_description);
UPDATE employee_details SET first_name = UPPER(first_name);
UPDATE departments SET department_head = UPPER(department_head);
UPDATE departments SET dept_name = LOWER(dept_name);
UPDATE projects SET status_code = LOWER(status_code);
UPDATE project_tasks SET priority = LOWER(priority);
UPDATE project_assignments SET status = LOWER(status);
UPDATE employee_details SET last_name = LOWER(last_name);
UPDATE departments SET location_code = LOWER(location_code);