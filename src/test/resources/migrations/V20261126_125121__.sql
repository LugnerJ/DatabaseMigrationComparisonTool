DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    role_type VARCHAR(20),
    internal_rating INTEGER,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    estimated_hours INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage NUMERIC(5, 2),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'HR', 'LON', 200000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'Marketing', 'SFO', 350000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (4, 'Sales', 'BER', 400000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (5, 'Operations', 'TOK', 600000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_type, internal_rating) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, 'Lead', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_type, internal_rating) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 80000.00, 'Junior', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_type, internal_rating) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-01', 75000.00, 'Staff', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_type, internal_rating) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-05-10', 85000.00, 'Senior', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_type, internal_rating) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 4, '2023-02-14', 70000.00, 'Junior', 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status, estimated_hours) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 101, 'Active', 2000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status, estimated_hours) VALUES (2, 'Website Overhaul', '2024-03-01', '2024-09-01', 2, 104, 'Planning', 1200);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status, estimated_hours) VALUES (3, 'Internal Audit', '2024-06-01', '2024-07-01', 3, 103, 'Active', 300);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status, estimated_hours) VALUES (4, 'Sales Outreach', '2024-04-01', '2025-01-01', 2, 105, 'Active', 800);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (1001, 1, 'Setup AWS environment', 102, '2024-02-01', 8);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (1002, 1, 'Migrate Databases', 101, '2024-03-01', 10);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (1003, 2, 'Design new UI', 104, '2024-04-15', 7);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (1004, 3, 'Prepare documentation', 103, '2024-06-15', 5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score) VALUES (1005, 4, 'Contact leads', 105, '2024-05-20', 6);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, allocation_percentage) VALUES (1, 101, 1, 50.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, allocation_percentage) VALUES (2, 102, 1, 100.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, allocation_percentage) VALUES (3, 104, 2, 80.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, allocation_percentage) VALUES (4, 103, 3, 20.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, allocation_percentage) VALUES (5, 105, 4, 90.00);
ALTER TABLE employees ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN roles_performed TEXT;
UPDATE employees SET seniority_years = EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date));
UPDATE projects SET budget_estimate = estimated_hours * 150.00;
UPDATE departments SET contact_person = 'General Manager';
UPDATE project_tasks SET priority_label = 'High' WHERE complexity_score > 7;
UPDATE project_tasks SET priority_label = 'Medium' WHERE complexity_score BETWEEN 4 AND 7;
UPDATE project_tasks SET priority_label = 'Low' WHERE complexity_score < 4;
UPDATE project_assignments SET roles_performed = 'Developer' WHERE emp_id = 101;
UPDATE project_assignments SET roles_performed = 'Admin' WHERE emp_id = 102;
UPDATE project_assignments SET roles_performed = 'Manager' WHERE emp_id = 103;
UPDATE project_assignments SET roles_performed = 'Designer' WHERE emp_id = 104;
UPDATE project_assignments SET roles_performed = 'Sales Associate' WHERE emp_id = 105;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN department_history TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_eligible BOOLEAN DEFAULT FALSE;
UPDATE employees SET department_history = 'Started in Initial Unit';
UPDATE projects SET version_number = 2 WHERE status = 'Active';
UPDATE departments SET office_floor = 1 WHERE location_code = 'NYC';
UPDATE departments SET office_floor = 2 WHERE location_code = 'LON';
UPDATE departments SET office_floor = 3 WHERE location_code = 'SFO';
UPDATE project_tasks SET is_flagged = TRUE WHERE complexity_score > 8;
UPDATE project_assignments SET bonus_eligible = TRUE WHERE allocation_percentage > 50.00;
ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE project_tasks RENAME COLUMN task_description TO details;
ALTER TABLE project_assignments RENAME COLUMN allocation_percentage TO effort;
ALTER TABLE employees ALTER COLUMN base_salary TYPE NUMERIC(14, 2);
ALTER TABLE projects ALTER COLUMN budget_estimate TYPE NUMERIC(16, 2);
ALTER TABLE departments ALTER COLUMN budget_limit TYPE NUMERIC(16, 2);
ALTER TABLE project_tasks ALTER COLUMN task_id TYPE INTEGER;
ALTER TABLE project_assignments ALTER COLUMN effort TYPE NUMERIC(6, 2);
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN duration_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE employees SET last_updated = CURRENT_TIMESTAMP;
UPDATE projects SET audit_trail = 'System Initialization';
UPDATE departments SET region_code = 'NA' WHERE location_code = 'NYC';
UPDATE departments SET region_code = 'EU' WHERE location_code = 'LON';
UPDATE project_tasks SET duration_days = 30;
UPDATE project_assignments SET notes = 'Primary resource';
ALTER TABLE employees ALTER COLUMN role_type DROP DEFAULT;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN floor_capacity INTEGER DEFAULT 50;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
UPDATE employees SET personal_email = 'private@provider.com';
UPDATE projects SET risk_factor = 2 WHERE priority_level = 1;
UPDATE departments SET floor_capacity = 100 WHERE office_floor = 1;
UPDATE project_tasks SET reviewer_id = 101;
UPDATE project_assignments SET hours_logged = 40;
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN details TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN notes TYPE TEXT;
ALTER TABLE employees ALTER COLUMN base_salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN contact_person SET DEFAULT 'Admin';
ALTER TABLE project_tasks ALTER COLUMN priority_label SET DEFAULT 'Normal';
ALTER TABLE project_assignments ALTER COLUMN roles_performed SET DEFAULT 'None'