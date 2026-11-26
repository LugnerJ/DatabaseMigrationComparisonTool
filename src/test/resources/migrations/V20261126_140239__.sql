DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ'
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER DEFAULT 0,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT, INSERT ON project_tasks TO intern_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'BLD-A');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 'BLD-B');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'BLD-C');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (4, 'Sales', 'BLD-D');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (5, 'Research', 'BLD-E');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000, 1, 'Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 60000, 2, 'Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 95000, 5, 'Researcher');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 55000, 3, 'HR Coord');

INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (501, 'Cloud Migration', 500000, '2023-01-01', 5);
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (502, 'Brand Refresh', 250000, '2023-03-01', 3);
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (503, 'New AI Tool', 750000, '2023-05-01', 5);
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (504, 'Sales Campaign', 150000, '2023-06-01', 2);
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (505, 'Employee Portal', 100000, '2023-07-01', 4);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1001, 501, 'Setup AWS', 101, '2023-02-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1002, 501, 'Data Migration', 102, '2023-02-15', 80);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1003, 502, 'Logo Design', 103, '2023-04-01', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1004, 503, 'Algorithm Training', 104, '2023-09-01', 200);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1005, 505, 'UI Mockups', 105, '2023-08-01', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(30);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET status_tag = 'IN_PROGRESS' WHERE project_id IN (501, 502, 503);
UPDATE projects SET status_tag = 'PLANNING' WHERE project_id IN (504, 505);

UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id IN (1001, 1004);
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id IN (1002, 1003);
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 1005;

UPDATE departments SET budget_limit = 1000000 WHERE dept_id = 1;
UPDATE departments SET budget_limit = 500000 WHERE dept_id = 2;
UPDATE departments SET budget_limit = 300000 WHERE dept_id = 3;
UPDATE departments SET budget_limit = 800000 WHERE dept_id = 4;
UPDATE departments SET budget_limit = 1200000 WHERE dept_id = 5;

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, assignment_type) VALUES (1, 501, 101, 'Lead', 160, '2023-01-01', 'PRIMARY');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, assignment_type) VALUES (2, 501, 102, 'Support', 80, '2023-01-01', 'SECONDARY');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, assignment_type) VALUES (3, 502, 103, 'Designer', 40, '2023-03-01', 'PRIMARY');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, assignment_type) VALUES (4, 503, 104, 'Lead Researcher', 200, '2023-05-01', 'PRIMARY');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, assignment_type) VALUES (5, 505, 105, 'Coordinator', 60, '2023-07-01', 'SECONDARY');

UPDATE project_assignments SET approved_by = 101 WHERE assignment_id IN (1, 2);
UPDATE project_assignments SET approved_by = 102 WHERE assignment_id = 3;
UPDATE project_assignments SET approved_by = 104 WHERE assignment_id = 4;
UPDATE project_assignments SET approved_by = 105 WHERE assignment_id = 5;

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN internal_note VARCHAR(255);

UPDATE employees SET access_level = 5 WHERE emp_id = 101;
UPDATE employees SET access_level = 2 WHERE emp_id = 102;
UPDATE employees SET access_level = 2 WHERE emp_id = 103;
UPDATE employees SET access_level = 4 WHERE emp_id = 104;
UPDATE employees SET access_level = 3 WHERE emp_id = 105;

ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

UPDATE projects SET tech_stack = 'PostgreSQL, Node.js' WHERE project_id = 501;
UPDATE projects SET tech_stack = 'Adobe Suite' WHERE project_id = 502;
UPDATE projects SET tech_stack = 'Python, PyTorch' WHERE project_id = 503;
UPDATE projects SET tech_stack = 'Salesforce' WHERE project_id = 504;
UPDATE projects SET tech_stack = 'React' WHERE project_id = 505;

ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;

UPDATE project_tasks SET task_type = 'DEVELOPMENT' WHERE project_id = 501;
UPDATE project_tasks SET task_type = 'DESIGN' WHERE project_id = 502;
UPDATE project_tasks SET task_type = 'RESEARCH' WHERE project_id = 503;
UPDATE project_tasks SET task_type = 'ADMIN' WHERE project_id = 505;

ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(50);

UPDATE employees SET years_of_experience = 10 WHERE emp_id = 101;
UPDATE employees SET years_of_experience = 5 WHERE emp_id = 102;
UPDATE employees SET years_of_experience = 3 WHERE emp_id = 103;
UPDATE employees SET years_of_experience = 12 WHERE emp_id = 104;
UPDATE employees SET years_of_experience = 2 WHERE emp_id = 105;

ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10)