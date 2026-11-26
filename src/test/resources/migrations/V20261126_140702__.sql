DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(200),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE developer_role;
CREATE ROLE analyst_role;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT developer_role TO dev_user;
GRANT analyst_role TO data_analyst;

INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'Analytics', 250000.00, 'Building B');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, 'Senior Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 85000.00, 'Data Scientist');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active', 'Moving all on-prem services to cloud infrastructure');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, description) VALUES (2, 'Data Pipeline', '2023-06-01', '2024-06-01', 2, 'Pending', 'Building internal data pipelines for real-time analytics');

INSERT INTO project_members (member_id, project_id, employee_id, role_name, joined_date) VALUES (1, 1, 101, 'Lead Architect', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role_name, joined_date) VALUES (2, 2, 102, 'Data Engineer', '2023-06-10');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, is_completed, estimated_hours) VALUES (1, 1, 101, 'Review Network Config', 1, '2023-02-01 17:00:00', TRUE, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, is_completed, estimated_hours) VALUES (2, 2, 102, 'Define Schema', 2, '2023-07-01 17:00:00', FALSE, 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (3, 'HR', 100000.00, 'Building C', 'HR001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (4, 'Sales', 300000.00, 'Building D', 'SL001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (5, 'Marketing', 200000.00, 'Building E', 'MK001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (6, 'Operations', 400000.00, 'Building F', 'OP001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (7, 'Support', 150000.00, 'Building G', 'SU001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (8, 'Research', 600000.00, 'Building H', 'RS001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (9, 'Finance', 450000.00, 'Building I', 'FI001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (10, 'Security', 350000.00, 'Building J', 'SE001');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-01-10', 60000.00, 'HR Manager', 'L');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-02-20', 70000.00, 'Sales Rep', 'M');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (105, 'Edward', 'Norton', 'edward@company.com', 5, '2022-03-30', 65000.00, 'Marketer', 'S');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (106, 'Frank', 'Castle', 'frank@company.com', 6, '2022-04-10', 80000.00, 'Ops Manager', 'T');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (107, 'Grace', 'Hopper', 'grace@company.com', 8, '2022-05-20', 120000.00, 'Researcher', 'A');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (108, 'Hank', 'Pym', 'hank@company.com', 8, '2022-06-30', 115000.00, 'Researcher', 'J');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (109, 'Ivy', 'Pepper', 'ivy@company.com', 10, '2022-07-10', 90000.00, 'Security Specialist', 'K');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, middle_name) VALUES (110, 'Jack', 'Frost', 'jack@company.com', 9, '2022-08-20', 95000.00, 'Financial Analyst', 'O');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, is_completed, estimated_hours, notes) VALUES (3, 1, 107, 'Research Cloud Security', 1, '2023-11-01 17:00:00', FALSE, 20, 'Urgent');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, is_completed, estimated_hours, notes) VALUES (4, 2, 108, 'Analyze Data Sources', 2, '2023-12-01 17:00:00', FALSE, 30, 'Review pending');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, is_completed, estimated_hours, notes) VALUES (5, 1, 109, 'Implement Firewall', 1, '2023-12-15 17:00:00', FALSE, 50, 'High priority');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, is_completed, estimated_hours, notes) VALUES (6, 2, 110, 'Financial Audit', 3, '2024-01-10 17:00:00', FALSE, 25, 'Standard procedure');

ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, description, project_manager_id, priority_rank) VALUES (3, 'HR Portal', '2023-09-01', '2024-09-01', 3, 'New', 'Employee self-service portal', 103, 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, description, project_manager_id, priority_rank) VALUES (4, 'Sales Dashboard', '2023-10-01', '2024-10-01', 4, 'Active', 'Real-time sales tracking', 104, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, description, project_manager_id, priority_rank) VALUES (5, 'Marketing Campaign', '2023-11-01', '2024-11-01', 5, 'Planning', 'Annual holiday campaign', 105, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, description, project_manager_id, priority_rank) VALUES (6, 'Ops Review', '2023-12-01', '2024-02-01', 6, 'Active', 'Operational workflow optimization', 106, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, description, project_manager_id, priority_rank) VALUES (7, 'Support Automation', '2024-01-01', '2024-12-01', 7, 'Pending', 'Chatbot implementation', 107, 1);

UPDATE departments SET contact_email = 'hr@company.com' WHERE department_id = 3;
UPDATE departments SET contact_email = 'sales@company.com' WHERE department_id = 4;
UPDATE departments SET contact_email = 'mkt@company.com' WHERE department_id = 5;
UPDATE departments SET contact_email = 'ops@company.com' WHERE department_id = 6;
UPDATE departments SET contact_email = 'supp@company.com' WHERE department_id = 7;
UPDATE departments SET contact_email = 'res@company.com' WHERE department_id = 8;
UPDATE departments SET contact_email = 'fin@company.com' WHERE department_id = 9;
UPDATE departments SET contact_email = 'sec@company.com' WHERE department_id = 10;

UPDATE project_tasks SET risk_score = 5 WHERE priority = 1;
UPDATE project_tasks SET risk_score = 3 WHERE priority = 2;
UPDATE project_tasks SET risk_score = 1 WHERE priority = 3;

UPDATE project_members SET hours_allocated = 20, last_review_date = '2023-09-01' WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 40, last_review_date = '2023-09-05' WHERE member_id = 2;

CREATE TABLE project_logs (
    log_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    message TEXT,
    severity VARCHAR(20)
);

INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (1, 1, 'Project Started', 'Info');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (2, 2, 'Data Imported', 'Info');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (3, 3, 'Kickoff Meeting', 'Info');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (4, 4, 'Dashboard Mockup Done', 'Info');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (5, 5, 'Creative Review', 'Info');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (6, 6, 'Analysis Finished', 'Info');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (7, 7, 'Vendor Selected', 'Info');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (8, 1, 'Security Breach Attempt', 'Critical');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (9, 2, 'Data Pipeline Failure', 'High');
INSERT INTO project_logs (log_id, project_id, message, severity) VALUES (10, 3, 'HR Policy Updated', 'Warning');