DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Bob', 'Johnson', 'bjohnson@corp.com', 2, '2019-11-05', 70000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (501, 'Cloud Migration', '2023-06-01', 101, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (502, 'Q4 Campaign', '2023-09-01', 103, 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1001, 501, 'Setup DB', 1, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1002, 501, 'Setup API', 2, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1003, 502, 'Content Creation', 1, 103);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (9001, 501, 101, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (9002, 501, 102, 'Dev', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (9003, 502, 103, 'Lead', 30);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (8001, 1001, 101, 'Started DB tasks.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (8002, 1002, 102, 'API structure defined.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (8003, 1003, 103, 'Design phase ongoing.');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = 3 WHERE priority = 2 AND project_id = 501;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
UPDATE departments SET region_code = 'US-E' WHERE dept_id = 1;
UPDATE departments SET region_code = 'US-W' WHERE dept_id = 2;
UPDATE departments SET region_code = 'US-N' WHERE dept_id = 3;
UPDATE employees SET employment_type = 'Full-Time' WHERE emp_id IN (101, 102, 103);
UPDATE projects SET category = 'IT' WHERE project_id = 501;
UPDATE projects SET category = 'Sales' WHERE project_id = 502;
UPDATE task_comments SET importance_score = 10;
UPDATE project_assignments SET is_active = TRUE;
UPDATE employees SET profile_summary = 'Senior Developer';
UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
UPDATE employees SET emergency_contact_name = 'Jane Doe' WHERE emp_id = 101;
UPDATE projects SET security_classification = 'Public';
UPDATE project_tasks SET is_milestone = TRUE WHERE priority = 1;
UPDATE project_assignments SET billable_hours = 0;
UPDATE departments SET cost_center_id = 1001;
UPDATE employees SET certifications = 'PMP';
UPDATE projects SET budget_estimate = 100000.00;
UPDATE project_tasks SET difficulty_rating = 5;
UPDATE task_comments SET visibility_level = 'Public';
UPDATE employees SET phone_number = '555-0100';
UPDATE employees SET last_login = CURRENT_TIMESTAMP;
UPDATE projects SET priority_level = 1;
UPDATE project_tasks SET estimated_hours = 10;
UPDATE departments SET internal_code = 'ENG-001';
UPDATE employees SET middle_name = 'Middle';
UPDATE project_assignments SET start_date = '2023-01-01';
UPDATE task_comments SET is_private = FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
UPDATE projects SET department_id = 1 WHERE project_id = 501;
UPDATE employees SET office_building = 'Main';
UPDATE projects SET client_name = 'Internal';
UPDATE project_tasks SET created_by_id = 101;
UPDATE project_assignments SET hourly_rate = 150.00;
UPDATE departments SET head_office_address = '123 Tech St';
UPDATE employees SET job_title = 'Engineer';
UPDATE projects SET project_lead_email = 'lead@corp.com';
UPDATE project_tasks SET completion_percentage = 0;
UPDATE task_comments SET reaction_code = 'thumbsup'