DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER DEFAULT 1,
    dept_id INTEGER REFERENCES departments(dept_id),
    employment_status VARCHAR(20) DEFAULT 'FULL_TIME'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    deadline_date DATE NOT NULL,
    priority_rating INTEGER DEFAULT 3,
    owner_id INTEGER REFERENCES employees(emp_id),
    project_phase VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    assigned_to_id INTEGER REFERENCES employees(emp_id),
    task_category VARCHAR(50) DEFAULT 'GENERAL'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100) NOT NULL,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT, UPDATE ON projects TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO lead_developer;
GRANT SELECT ON project_assignments TO lead_developer;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY-01');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Research', 'US-CA-02');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'US-TX-03');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (4, 'Sales', 'UK-LDN-01');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (5, 'Marketing', 'DE-BER-01');

INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id) VALUES (104, 'Diana', 'Prince', 'diana.p@corp.com', 4);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id) VALUES (105, 'Edward', 'Norton', 'edward.n@corp.com', 5);

INSERT INTO projects (project_id, project_title, start_date, deadline_date, owner_id) VALUES (1001, 'Alpha Migration', '2023-01-01', '2024-01-01', 101);
INSERT INTO projects (project_id, project_title, start_date, deadline_date, owner_id) VALUES (1002, 'Beta Research', '2023-06-01', '2025-01-01', 103);
INSERT INTO projects (project_id, project_title, start_date, deadline_date, owner_id) VALUES (1003, 'Gamma Launch', '2023-09-01', '2024-06-01', 104);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to_id) VALUES (5001, 1001, 'Setup Database', 101);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to_id) VALUES (5002, 1001, 'Configure Networking', 102);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to_id) VALUES (5003, 1002, 'Literature Review', 103);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to_id) VALUES (5004, 1003, 'Social Media Campaign', 105);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (9001, 101, 1001, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (9002, 102, 1001, 'DevOps Engineer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (9003, 103, 1002, 'Lead Researcher');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (9004, 104, 1003, 'Marketing Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (9005, 105, 1003, 'Content Creator');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN notes_archive TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;

UPDATE employees SET office_phone = '555-0101' WHERE emp_id = 101;
UPDATE projects SET risk_level = 'LOW' WHERE project_id = 1001;
UPDATE tasks SET is_flagged = TRUE WHERE task_id = 5001;
UPDATE departments SET division_name = 'Technology' WHERE dept_id = 1;
UPDATE project_assignments SET hourly_rate = 150.00 WHERE assignment_id = 9001;
UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1001;
UPDATE tasks SET notes_archive = 'Standard priority' WHERE task_id = 5001;
UPDATE departments SET room_count = 10 WHERE dept_id = 1;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 9001;
UPDATE employees SET emergency_contact_name = 'John Doe' WHERE emp_id = 101;
UPDATE projects SET internal_code = 'P-1001' WHERE project_id = 1001;
UPDATE tasks SET due_date = '2023-12-31' WHERE task_id = 5001;
UPDATE departments SET floor_number = 3 WHERE dept_id = 1;
UPDATE project_assignments SET contract_type = 'CONTRACTOR' WHERE assignment_id = 9001;
UPDATE employees SET office_phone = '555-0102' WHERE emp_id = 102;
UPDATE projects SET risk_level = 'MEDIUM' WHERE project_id = 1002;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 5002;
UPDATE departments SET division_name = 'Science' WHERE dept_id = 2;
UPDATE project_assignments SET hourly_rate = 120.00 WHERE assignment_id = 9002;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 102;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 1002;
UPDATE tasks SET notes_archive = 'Technical work' WHERE task_id = 5002;
UPDATE departments SET room_count = 5 WHERE dept_id = 2;
UPDATE project_assignments SET skill_level = 4 WHERE assignment_id = 9002;
UPDATE employees SET emergency_contact_name = 'Jane Doe' WHERE emp_id = 102;
UPDATE projects SET internal_code = 'P-1002' WHERE project_id = 1002;
UPDATE tasks SET due_date = '2024-12-31' WHERE task_id = 5002;
UPDATE departments SET floor_number = 2 WHERE dept_id = 2;
UPDATE project_assignments SET contract_type = 'FULL_TIME' WHERE assignment_id = 9002;
UPDATE employees SET office_phone = '555-0103' WHERE emp_id = 103;
UPDATE projects SET risk_level = 'HIGH' WHERE project_id = 1003;
UPDATE tasks SET is_flagged = TRUE WHERE task_id = 5003;
UPDATE departments SET division_name = 'Retail' WHERE dept_id = 4;
UPDATE project_assignments SET hourly_rate = 90.00 WHERE assignment_id = 9003;
UPDATE employees SET middle_name = 'Ray' WHERE emp_id = 103;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 1003;
UPDATE tasks SET notes_archive = 'Research phase' WHERE task_id = 5003;
UPDATE departments SET room_count = 12 WHERE dept_id = 4;
UPDATE project_assignments SET skill_level = 3 WHERE assignment_id = 9003;
UPDATE employees SET emergency_contact_name = 'Sam Doe' WHERE emp_id = 103;
UPDATE projects SET internal_code = 'P-1003' WHERE project_id = 1003;
UPDATE tasks SET due_date = '2024-05-31' WHERE task_id = 5003;
UPDATE departments SET floor_number = 1 WHERE dept_id = 4;
UPDATE project_assignments SET contract_type = 'PART_TIME' WHERE assignment_id = 9003;
UPDATE employees SET office_phone = '555-0104' WHERE emp_id = 104;
UPDATE projects SET risk_level = 'LOW' WHERE project_id = 1001;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 5004;
UPDATE departments SET division_name = 'Marketing' WHERE dept_id = 5;
UPDATE project_assignments SET hourly_rate = 110.00 WHERE assignment_id = 9004;
UPDATE employees SET middle_name = 'Joy' WHERE emp_id = 104;
UPDATE projects SET budget_estimate = 40000.00 WHERE project_id = 1001;
UPDATE tasks SET notes_archive = 'Campaign focus' WHERE task_id = 5004;
UPDATE departments SET room_count = 8 WHERE dept_id = 5;
UPDATE project_assignments SET skill_level = 4 WHERE assignment_id = 9004;
UPDATE employees SET emergency_contact_name = 'Pat Doe' WHERE emp_id = 104;
UPDATE projects SET internal_code = 'P-1001-A' WHERE project_id = 1001;
UPDATE tasks SET due_date = '2024-06-30' WHERE task_id = 5004;
UPDATE departments SET floor_number = 4 WHERE dept_id = 5;
UPDATE project_assignments SET contract_type = 'FULL_TIME' WHERE assignment_id = 9004;
UPDATE employees SET office_phone = '555-0105' WHERE emp_id = 105;
UPDATE projects SET risk_level = 'MEDIUM' WHERE project_id = 1002;
UPDATE tasks SET is_flagged = TRUE WHERE task_id = 5001;
UPDATE departments SET division_name = 'Research' WHERE dept_id = 2;
UPDATE project_assignments SET hourly_rate = 130.00 WHERE assignment_id = 9005;
UPDATE employees SET middle_name = 'Al' WHERE emp_id = 105;
UPDATE projects SET budget_estimate = 65000.00 WHERE project_id = 1002;
UPDATE tasks SET notes_archive = 'Archive review' WHERE task_id = 5001;
UPDATE departments SET room_count = 6 WHERE dept_id = 2;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 9005;
UPDATE employees SET emergency_contact_name = 'Kim Doe' WHERE emp_id = 105;
UPDATE projects SET internal_code = 'P-1002-B' WHERE project_id = 1002;
UPDATE tasks SET due_date = '2024-11-30' WHERE task_id = 5001;
UPDATE departments SET floor_number = 2 WHERE dept_id = 2;
UPDATE project_assignments SET contract_type = 'CONTRACTOR' WHERE assignment_id = 9005