DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'London', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Marketing', 'San Francisco', 350000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Tokyo', 450000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Legal', 'Berlin', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice.s@example.com', 95000, 1, '2020-01-15', 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob.j@example.com', 85000, 1, '2021-03-10', 'Backend Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (103, 'Charlie', 'Brown', 'c.brown@example.com', 75000, 2, '2019-11-20', 'HR Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (104, 'David', 'Wilson', 'd.wilson@example.com', 90000, 3, '2022-05-05', 'Marketing Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (105, 'Eve', 'Davis', 'e.davis@example.com', 80000, 4, '2023-02-12', 'Sales Rep');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (502, 'Internal Portal', '2024-06-01', '2024-09-01', 102, 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (503, 'Global Campaign', '2024-03-15', '2024-08-15', 104, 'Active', 3);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1001, 501, 'Setup Kubernetes Cluster', 101, '2024-02-01', TRUE, 40.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1002, 501, 'Configure Database Backup', 102, '2024-03-01', FALSE, 20.50);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1003, 502, 'User Auth Module', 102, '2024-07-01', FALSE, 60.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1004, 503, 'Create Social Ads', 104, '2024-04-01', TRUE, 15.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1005, 503, 'Email Marketing Setup', 104, '2024-05-01', FALSE, 25.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title, phone_number, address, middle_name, emergency_contact, active_status) VALUES (201, 'Frank', 'Miller', 'f.miller@example.com', 92000, 5, '2021-08-20', 'Legal Counsel', '555-0101', '123 Pine St', 'J', 'Jane Miller', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title, phone_number, address, middle_name, emergency_contact, active_status) VALUES (202, 'Grace', 'Hopper', 'g.hopper@example.com', 120000, 1, '2015-05-15', 'Senior Architect', '555-0102', '456 Oak Rd', 'A', 'Ada Lovelace', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title, phone_number, address, middle_name, emergency_contact, active_status) VALUES (203, 'Henry', 'Ford', 'h.ford@example.com', 110000, 3, '2018-09-10', 'Strategy Lead', '555-0103', '789 Maple Ave', 'T', 'Clara Ford', TRUE);

UPDATE projects SET budget_estimate = 100000.00, client_name = 'CloudCorp', risk_level = 'Low', category = 'IT' WHERE project_id = 501;
UPDATE projects SET budget_estimate = 50000.00, client_name = 'Internal', risk_level = 'Medium', category = 'Software' WHERE project_id = 502;
UPDATE projects SET budget_estimate = 75000.00, client_name = 'GlobalBrand', risk_level = 'High', category = 'Marketing' WHERE project_id = 503;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, changed_by) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, action_type, changed_by) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, changed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, changed_by) VALUES ('employees', 'UPDATE', 'admin');

ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE project_tasks SET priority = 'High', tags = 'infra,cloud', complexity_score = 5 WHERE task_id = 1001;
UPDATE project_tasks SET priority = 'Medium', tags = 'db,backup', complexity_score = 3 WHERE task_id = 1002;
UPDATE project_tasks SET priority = 'Critical', tags = 'auth,security', complexity_score = 8 WHERE task_id = 1003;
UPDATE project_tasks SET priority = 'Low', tags = 'social,ads', complexity_score = 2 WHERE task_id = 1004;
UPDATE project_tasks SET priority = 'Medium', tags = 'email', complexity_score = 4 WHERE task_id = 1005;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE departments SET department_head_id = 101, is_remote_friendly = TRUE, cost_center_code = 'CC100', contact_email = 'eng@example.com' WHERE dept_id = 1;
UPDATE departments SET department_head_id = 103, is_remote_friendly = FALSE, cost_center_code = 'CC200', contact_email = 'hr@example.com' WHERE dept_id = 2;
UPDATE departments SET department_head_id = 104, is_remote_friendly = TRUE, cost_center_code = 'CC300', contact_email = 'mkt@example.com' WHERE dept_id = 3;
UPDATE departments SET department_head_id = 105, is_remote_friendly = FALSE, cost_center_code = 'CC400', contact_email = 'sales@example.com' WHERE dept_id = 4;
UPDATE departments SET department_head_id = 201, is_remote_friendly = TRUE, cost_center_code = 'CC500', contact_email = 'legal@example.com' WHERE dept_id = 5;

ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);

UPDATE employees SET years_of_experience = 10 WHERE emp_id = 101;
UPDATE employees SET years_of_experience = 8 WHERE emp_id = 102;
UPDATE employees SET years_of_experience = 12 WHERE emp_id = 103;
UPDATE employees SET years_of_experience = 5 WHERE emp_id = 104;
UPDATE employees SET years_of_experience = 3 WHERE emp_id = 105;
UPDATE employees SET years_of_experience = 15 WHERE emp_id = 201;
UPDATE employees SET years_of_experience = 20 WHERE emp_id = 202;
UPDATE employees SET years_of_experience = 7 WHERE emp_id = 203;

CREATE TABLE skill_sets (
    skill_id INTEGER PRIMARY KEY,
    skill_name VARCHAR(100),
    category VARCHAR(100)
);

INSERT INTO skill_sets (skill_id, skill_name, category) VALUES (1, 'PostgreSQL', 'Database');
INSERT INTO skill_sets (skill_id, skill_name, category) VALUES (2, 'Java', 'Programming');
INSERT INTO skill_sets (skill_id, skill_name, category) VALUES (3, 'Python', 'Programming');
INSERT INTO skill_sets (skill_id, skill_name, category) VALUES (4, 'AWS', 'Cloud');
INSERT INTO skill_sets (skill_id, skill_name, category) VALUES (5, 'Project Management', 'Soft Skill');

ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_link TEXT;

UPDATE projects SET project_lead_email = 'alice.s@example.com', stakeholder_group = 'Execs', version_number = '1.0.0', is_public = TRUE, repository_link = 'github.com/corp/project1' WHERE project_id = 501;
UPDATE projects SET project_lead_email = 'bob.j@example.com', stakeholder_group = 'Internal', version_number = '0.1.0', is_public = FALSE, repository_link = 'github.com/corp/project2' WHERE project_id = 502;
UPDATE projects SET project_lead_email = 'd.wilson@example.com', stakeholder_group = 'Clients', version_number = '2.1.5', is_public = TRUE, repository_link = 'github.com/corp/project3' WHERE project_id = 503;

GRANT SELECT ON skill_sets TO developer_user;
GRANT SELECT ON audit_log TO project_manager;
REVOKE ALL ON audit_log FROM developer_user