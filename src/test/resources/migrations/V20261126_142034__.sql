DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Floor 2', 150000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Floor 3', 300000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Sales', 'Floor 4', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Finance', 'Floor 5', 400000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Operations', 'Floor 6', 350000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 'Software Engineer', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-05-22', 'HR Manager', 85000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@company.com', '2021-03-10', 'Marketing Specialist', 70000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) VALUES ('Bob', 'Davis', 'bob.davis@company.com', '2018-11-02', 'Sales Lead', 90000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) VALUES ('Charlie', 'Wilson', 'charlie.wilson@company.com', '2022-06-15', 'Financial Analyst', 80000, 5);

INSERT INTO projects (project_name, start_date, end_date, priority_level, assigned_manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, assigned_manager_id, status) VALUES ('HR Portal Upgrade', '2023-02-01', '2023-08-01', 2, 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, priority_level, assigned_manager_id, status) VALUES ('Global Marketing Campaign', '2023-03-01', '2023-09-01', 3, 3, 'Active');

INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours, assigned_to_emp_id, due_date) VALUES (1, 'Architect AWS setup', 40, 35, 1, '2023-02-15');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours, assigned_to_emp_id, due_date) VALUES (1, 'Migrate databases', 80, 70, 1, '2023-04-15');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours, assigned_to_emp_id, due_date) VALUES (2, 'Design wireframes', 20, 15, 2, '2023-03-01');

INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated, start_date) VALUES (1, 1, 'Lead Architect', 200, '2023-01-01');
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated, start_date) VALUES (2, 2, 'Project Coordinator', 100, '2023-02-01');
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated, start_date) VALUES (3, 3, 'Content Strategist', 150, '2023-03-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN technical_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15,2);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN assigned_to_emp_id SET NOT NULL;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE dept_id = 2;
UPDATE employees SET salary = salary * 1.04 WHERE dept_id = 3;
UPDATE projects SET budget_total = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_total = 25000.00 WHERE project_id = 2;
UPDATE projects SET budget_total = 75000.00 WHERE project_id = 3;

GRANT manager_role TO analyst_user;
REVOKE ALL PRIVILEGES ON TABLE project_tasks FROM analyst_user;
GRANT SELECT (task_description, due_date) ON project_tasks TO analyst_user;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    changed_by VARCHAR(100),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO audit_log (action_type, table_name, changed_by, details) VALUES ('INSERT', 'employees', 'system_admin', 'Added new employee John Doe');
INSERT INTO audit_log (action_type, table_name, changed_by, details) VALUES ('UPDATE', 'employees', 'system_admin', 'Increased salary for Engineering department');

CREATE TABLE office_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100),
    purchase_date DATE,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    serial_number VARCHAR(100) UNIQUE
);

INSERT INTO office_assets (asset_name, purchase_date, assigned_to_emp_id, serial_number) VALUES ('Laptop Dell XPS', '2023-01-10', 1, 'SN-1001');
INSERT INTO office_assets (asset_name, purchase_date, assigned_to_emp_id, serial_number) VALUES ('Monitor UltraWide', '2023-01-12', 1, 'SN-1002');
INSERT INTO office_assets (asset_name, purchase_date, assigned_to_emp_id, serial_number) VALUES ('Ergonomic Chair', '2023-02-01', 2, 'SN-2001');

CREATE TABLE certifications (
    cert_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    cert_name VARCHAR(200),
    issued_date DATE,
    expiry_date DATE
);

INSERT INTO certifications (emp_id, cert_name, issued_date, expiry_date) VALUES (1, 'AWS Certified Solutions Architect', '2023-01-01', '2026-01-01');
INSERT INTO certifications (emp_id, cert_name, issued_date, expiry_date) VALUES (3, 'Google Analytics Individual Qualification', '2023-03-01', '2024-03-01');

CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    score INTEGER,
    comments TEXT,
    submitted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO feedback (emp_id, score, comments) VALUES (1, 5, 'Great work environment.');
INSERT INTO feedback (emp_id, score, comments) VALUES (2, 4, 'Good benefits.');

CREATE TABLE maintenance_schedules (
    schedule_id SERIAL PRIMARY KEY,
    asset_id INTEGER REFERENCES office_assets(asset_id),
    maintenance_date DATE,
    technician_name VARCHAR(100),
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO maintenance_schedules (asset_id, maintenance_date, technician_name, completed) VALUES (1, '2024-01-01', 'Tech Support Team', FALSE);
INSERT INTO maintenance_schedules (asset_id, maintenance_date, technician_name, completed) VALUES (2, '2024-01-01', 'Tech Support Team', FALSE);

CREATE TABLE training_programs (
    program_id SERIAL PRIMARY KEY,
    program_name VARCHAR(200),
    description TEXT,
    max_participants INTEGER
);

INSERT INTO training_programs (program_name, description, max_participants) VALUES ('Advanced SQL Optimization', 'Deep dive into Postgres internals', 20);
INSERT INTO training_programs (program_name, description, max_participants) VALUES ('Project Management Fundamentals', 'Best practices for project delivery', 30);

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    program_id INTEGER REFERENCES training_programs(program_id),
    enrollment_date DATE
);

INSERT INTO enrollments (emp_id, program_id, enrollment_date) VALUES (1, 1, '2023-05-01');
INSERT INTO enrollments (emp_id, program_id, enrollment_date) VALUES (2, 2, '2023-05-01');

ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);

UPDATE departments SET office_hours = '9AM-5PM', manager_name = 'Alice Smith' WHERE dept_id = 1;
UPDATE departments SET office_hours = '8AM-6PM', manager_name = 'Bob Jones' WHERE dept_id = 2;
UPDATE departments SET office_hours = '9AM-5PM', manager_name = 'Charlie Brown' WHERE dept_id = 3;

ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_milestone = TRUE WHERE task_id = 2;
UPDATE project_tasks SET blocker_task_id = 1 WHERE task_id = 2;

ALTER TABLE certifications ADD COLUMN provider_name VARCHAR(100);
ALTER TABLE certifications ADD COLUMN verification_link TEXT;

UPDATE certifications SET provider_name = 'Amazon Web Services' WHERE cert_id = 1;
UPDATE certifications SET provider_name = 'Google' WHERE cert_id = 2;

ALTER TABLE training_programs ADD COLUMN instructor_name VARCHAR(100);
ALTER TABLE training_programs ADD COLUMN cost_per_head NUMERIC(10,2);

UPDATE training_programs SET instructor_name = 'Dr. Postgres', cost_per_head = 500.00 WHERE program_id = 1;
UPDATE training_programs SET instructor_name = 'Mr. Manager', cost_per_head = 200.00 WHERE program_id = 2;

CREATE TABLE exit_surveys (
    survey_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    reason_for_leaving TEXT,
    exit_date DATE,
    overall_rating INTEGER
);

CREATE TABLE payroll_adjustments (
    adjustment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    amount NUMERIC(10,2),
    adjustment_date DATE,
    reason TEXT
);

INSERT INTO payroll_adjustments (emp_id, amount, adjustment_date, reason) VALUES (1, 1000.00, '2023-06-01', 'Performance Bonus');
INSERT INTO payroll_adjustments (emp_id, amount, adjustment_date, reason) VALUES (4, 500.00, '2023-06-01', 'Sales Commission');

CREATE TABLE hardware_requests (
    request_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    item_requested VARCHAR(100),
    status VARCHAR(50),
    request_date DATE
);

INSERT INTO hardware_requests (emp_id, item_requested, status, request_date) VALUES (1, 'Additional Monitor', 'Pending', '2023-06-05');
INSERT INTO hardware_requests (emp_id, item_requested, status, request_date) VALUES (3, 'New Keyboard', 'Approved', '2023-06-05');

CREATE TABLE skill_sets (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE,
    proficiency_level VARCHAR(20)
);

INSERT INTO skill_sets (skill_name, proficiency_level) VALUES ('SQL', 'Expert');
INSERT INTO skill_sets (skill_name, proficiency_level) VALUES ('Java', 'Intermediate');
INSERT INTO skill_sets (skill_name, proficiency_level) VALUES ('Marketing Strategy', 'Advanced');

CREATE TABLE employee_skills (
    id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_id INTEGER REFERENCES skill_sets(skill_id)
);

INSERT INTO employee_skills (emp_id, skill_id) VALUES (1, 1);
INSERT INTO employee_skills (emp_id, skill_id) VALUES (1, 2);
INSERT INTO employee_skills (emp_id, skill_id) VALUES (3, 3);