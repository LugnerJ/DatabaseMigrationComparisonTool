DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(3),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    title VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER,
    comment_text TEXT,
    created_by INTEGER,
    created_on TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 250000.00, 'SFO');
INSERT INTO departments (name, budget, location_code) VALUES ('HR', 100000.00, 'LAX');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@example.com', '2019-07-10', 70000);

INSERT INTO projects (name, description, start_date, priority) VALUES ('Cloud Migration', 'Moving infrastructure to cloud', '2023-01-01', 5);
INSERT INTO projects (name, description, start_date, priority) VALUES ('Security Audit', 'Review system security', '2023-06-01', 4);

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Configure VPC', 'In Progress', 40);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Setup DB Cluster', 'Pending', 60);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial configuration started', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Need more permissions', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, middle_name) VALUES (3, 'Alice', 'White', 'awhite@example.com', '2022-09-01', 65000, 'Marie');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, middle_name) VALUES (3, 'Charlie', 'Davis', 'cdavis@example.com', '2023-02-15', 68000, 'James');

UPDATE projects SET manager_id = 1 WHERE name = 'Cloud Migration';
UPDATE projects SET manager_id = 2 WHERE name = 'Security Audit';

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Reviewing requirements', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Access granted', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Security Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Analyst');

ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE tasks SET due_date = '2023-12-31' WHERE project_id = 1;
UPDATE tasks SET due_date = '2023-11-15' WHERE project_id = 2;

INSERT INTO departments (name, budget, location_code, description) VALUES ('Marketing', 150000.00, 'CHI', 'Campaigns and Outreach');
INSERT INTO departments (name, budget, location_code, description) VALUES ('IT', 300000.00, 'NYC', 'Internal IT Support');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (4, 'Eve', 'Black', 'eblack@example.com', '2023-05-10', 75000, '555-0101');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (5, 'Frank', 'Green', 'fgreen@example.com', '2023-06-20', 80000, '555-0202');

UPDATE project_assignments SET is_lead = TRUE WHERE employee_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE employee_id = 2;

INSERT INTO task_comments (task_id, comment_text, created_by, created_on) VALUES (1, 'Meeting scheduled', 1, '2023-10-01 10:00:00');
INSERT INTO task_comments (task_id, comment_text, created_by, created_on) VALUES (2, 'Deadline extended', 2, '2023-10-05 14:30:00');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE department_id = 2;

INSERT INTO tasks (project_id, title, status, estimated_hours, priority_level) VALUES (2, 'Backup Servers', 'Pending', 20, 'High');
INSERT INTO tasks (project_id, title, status, estimated_hours, priority_level) VALUES (2, 'Patch Firewall', 'Pending', 15, 'Critical');

UPDATE projects SET description = 'Overall infrastructure cloud migration' WHERE id = 1;
UPDATE projects SET description = 'Annual security review and patch' WHERE id = 2;

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (2, 5, 'Junior Admin', '2023-07-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 4, 'Consultant', '2023-08-01');

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN tags TEXT;

UPDATE departments SET head_of_dept_id = 1 WHERE name = 'Engineering';
UPDATE departments SET head_of_dept_id = 3 WHERE name = 'Sales';
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE id = 2;

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Starting backups', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Urgent patch applied', 5);

UPDATE tasks SET tags = 'Infrastructure' WHERE project_id = 1;
UPDATE tasks SET tags = 'Security' WHERE project_id = 2;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Grace', 'Hopper', 'ghopper@example.com', '2023-08-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Hank', 'Miller', 'hmiller@example.com', '2023-09-01', 72000);

UPDATE employees SET emergency_contact = 'Jane Doe' WHERE first_name = 'John';
UPDATE employees SET emergency_contact = 'Bob Smith' WHERE first_name = 'Alice';

ALTER TABLE tasks ADD COLUMN closed_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

UPDATE projects SET status = 'In Progress' WHERE name = 'Cloud Migration';
UPDATE projects SET status = 'Completed' WHERE name = 'Security Audit';

INSERT INTO departments (name, budget, location_code, internal_code) VALUES ('Legal', 200000.00, 'NYC', 'LEG-01');
INSERT INTO departments (name, budget, location_code, internal_code) VALUES ('Operations', 400000.00, 'SFO', 'OPS-01');

UPDATE employees SET salary = 90000 WHERE first_name = 'John';
UPDATE employees SET salary = 95000 WHERE first_name = 'Jane';

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Backup complete', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Patch verified', 5);

ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE projects SET category = 'IT' WHERE name = 'Cloud Migration';
UPDATE projects SET category = 'Cybersecurity' WHERE name = 'Security Audit';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, home_address) VALUES (1, 'Ivy', 'Jones', 'ijones@example.com', '2023-10-01', 88000, '123 Maple St');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, home_address) VALUES (2, 'Jack', 'King', 'jking@example.com', '2023-10-05', 71000, '456 Oak Ave');

UPDATE tasks SET complexity_score = 5 WHERE project_id = 1;
UPDATE tasks SET complexity_score = 8 WHERE project_id = 2;

UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
UPDATE projects SET status = 'Finalized' WHERE status = 'Completed';

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Refactoring code', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Optimizing tables', 2);

ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;

UPDATE projects SET client_name = 'Internal' WHERE name = 'Cloud Migration';
UPDATE projects SET client_name = 'Third-Party' WHERE name = 'Security Audit';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, certifications) VALUES (1, 'Karl', 'Levin', 'klevin@example.com', '2023-11-01', 99000, 'AWS Solutions Architect');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, certifications) VALUES (5, 'Lisa', 'Mott', 'lmott@example.com', '2023-11-05', 82000, 'CompTIA Security+');

UPDATE departments SET cost_center_id = 1001 WHERE name = 'Engineering';
UPDATE departments SET cost_center_id = 2001 WHERE name = 'Sales';

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Final report generated', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'System reboot scheduled', 5);

UPDATE projects SET category = 'Enterprise' WHERE id = 1;
UPDATE projects SET category = 'Compliance' WHERE id = 2;

ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE tasks ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;

UPDATE employees SET supervisor_id = 1 WHERE department_id = 1 AND id != 1;
UPDATE employees SET supervisor_id = 3 WHERE department_id = 2 AND id != 3;

UPDATE tasks SET risk_factor = 2 WHERE title = 'Configure VPC';
UPDATE tasks SET risk_factor = 9 WHERE title = 'Patch Firewall';

UPDATE projects SET owner_id = 1 WHERE name = 'Cloud Migration';
UPDATE projects SET owner_id = 2 WHERE name = 'Security Audit';

UPDATE departments SET office_floor = 1 WHERE location_code = 'NYC';
UPDATE departments SET office_floor = 2 WHERE location_code = 'SFO';

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Everything looks good', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for QA', 2);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Mike', 'Nolan', 'mnolan@example.com', '2023-12-01', 77000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Nina', 'Olsen', 'nolsen@example.com', '2023-12-05', 69000);

UPDATE projects SET budget_estimate = 60000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 30000.00 WHERE id = 2;

ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'Private';
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);

UPDATE employees SET health_insurance_plan = 'Gold' WHERE salary > 80000;
UPDATE employees SET health_insurance_plan = 'Silver' WHERE salary <= 80000;

UPDATE tasks SET version_tag = 'v1.0' WHERE project_id = 1;
UPDATE tasks SET version_tag = 'v2.1' WHERE project_id = 2;

UPDATE projects SET visibility = 'Public' WHERE category = 'Enterprise';
UPDATE projects SET visibility = 'Private' WHERE category = 'Compliance';

UPDATE departments SET business_unit = 'Tech' WHERE name = 'Engineering';
UPDATE departments SET business_unit = 'Corporate' WHERE name = 'Sales';

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Version 1.0 finalized', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Version 2.1 deployment', 2);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Oscar', 'Perez', 'operez@example.com', '2024-01-01', 78000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Paul', 'Quinn', 'pquinn@example.com', '2024-01-05', 70000);

UPDATE projects SET budget_estimate = budget_estimate * 1.1;
UPDATE tasks SET risk_factor = risk_factor + 1 WHERE status = 'Pending';

UPDATE employees SET salary = salary + 500 WHERE is_active = TRUE;
UPDATE departments SET budget = budget + 10000;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

UPDATE departments SET region = 'North America' WHERE location_code = 'NYC';
UPDATE departments SET region = 'West Coast' WHERE location_code = 'SFO';

UPDATE tasks SET effort_estimate_days = estimated_hours / 8;
UPDATE projects SET last_updated = CURRENT_TIMESTAMP;

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Optimizing efficiency', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Reducing effort', 5);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Quinn', 'Ross', 'qross@example.com', '2024-01-10', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Riley', 'Scott', 'rscott@example.com', '2024-01-15', 72000);

UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE is_active = TRUE;
UPDATE tasks SET effort_estimate_days = 1 WHERE effort_estimate_days = 0;

ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20) DEFAULT 'EN';
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(255);

UPDATE departments SET manager_contact = 'mgr_eng@example.com' WHERE name = 'Engineering';
UPDATE departments SET manager_contact = 'mgr_sales@example.com' WHERE name = 'Sales';

UPDATE tasks SET attachment_path = '/docs/task_' || id || '.pdf';
UPDATE projects SET archived = FALSE;

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Language pack updated', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Docs attached', 2);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Sam', 'Taylor', 'staylor@example.com', '2024-01-20', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Tina', 'Underwood', 'tunderwood@example.com', '2024-01-25', 74000);

UPDATE employees SET language_preference = 'FR' WHERE first_name = 'Jane';
UPDATE employees SET language_preference = 'ES' WHERE first_name = 'Oscar';

UPDATE projects SET archived = TRUE WHERE name = 'Security Audit';
UPDATE tasks SET status = 'Archived' WHERE project_id IN (SELECT id FROM projects WHERE archived = TRUE);

UPDATE departments SET budget = 1000000 WHERE name = 'Engineering';
UPDATE departments SET budget = 500000 WHERE name = 'Sales';

UPDATE employees SET salary = salary * 1.1 WHERE department_id = 1;
UPDATE tasks SET effort_estimate_days = effort_estimate_days * 2 WHERE risk_factor > 5;

UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE status = 'Active';
UPDATE departments SET active_status = TRUE;

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'End of migration phase', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Project archived', 2);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Ulysses', 'Vance', 'uvance@example.com', '2024-02-01', 91000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Vera', 'Wade', 'vwade@example.com', '2024-02-05', 73000);

UPDATE employees SET last_login = '2024-02-10 09:00:00';
UPDATE tasks SET complexity_score = complexity_score + 1;

UPDATE projects SET visibility = 'Public' WHERE archived = FALSE;
UPDATE departments SET region = 'International' WHERE region IS NULL;

UPDATE employees SET salary = 100000 WHERE salary > 95000;
UPDATE projects SET budget_estimate = budget_estimate + 5000 WHERE status = 'Active';

UPDATE task_comments SET comment_text = UPPER(comment_text);
UPDATE departments SET name = UPPER(name);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'REVIEW COMPLETE', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'LOGGING ENABLED', 5);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Will', 'Xavier', 'wxavier@example.com', '2024-02-10', 79000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Xena', 'Young', 'xyoung@example.com', '2024-02-15', 71000);

UPDATE employees SET is_active = FALSE WHERE last_login < '2024-02-01';
UPDATE tasks SET status = 'Completed' WHERE status = 'In Progress' AND due_date < CURRENT_DATE;

UPDATE projects SET category = 'Management' WHERE category IS NULL;
UPDATE departments SET business_unit = 'Operations' WHERE business_unit IS NULL;

UPDATE employees SET salary = salary - 1000 WHERE salary > 90000;
UPDATE tasks SET priority_level = 'Low' WHERE effort_estimate_days < 2;

UPDATE projects SET last_updated = CURRENT_TIMESTAMP;
UPDATE departments SET active_status = TRUE;

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'FINAL SUBMISSION', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'SECURITY PATCH SUCCESSFUL', 5);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Yara', 'Zane', 'yzane@example.com', '2024-02-20', 87000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Zane', 'Abel', 'zabel@example.com', '2024-02-25', 92000);

UPDATE employees SET language_preference = 'EN' WHERE language_preference IS NULL;
UPDATE tasks SET attachment_path = 'none' WHERE attachment_path IS NULL;

UPDATE projects SET visibility = 'Private' WHERE archived = TRUE;
UPDATE departments SET budget = 200000 WHERE budget < 100000;

UPDATE employees SET salary = 80000 WHERE salary < 70000;
UPDATE tasks SET risk_factor = 5 WHERE risk_factor IS NULL;

UPDATE projects SET last_updated = CURRENT_TIMESTAMP;
UPDATE departments SET active_status = TRUE;

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'ARCHIVED', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'CLOSED', 2);