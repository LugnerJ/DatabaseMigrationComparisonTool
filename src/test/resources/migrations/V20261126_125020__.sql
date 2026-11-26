DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 200000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Robert', 'Brown', 'robert.brown@company.com', 2, '2019-11-05', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Emily', 'Davis', 'emily.davis@company.com', 3, '2022-06-10', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Michael', 'Wilson', 'michael.wilson@company.com', 4, '2018-08-30', 105000);

INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Security Audit', '2023-06-01', '2023-09-01', 'Planned', 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Mobile App Redesign', '2023-02-15', '2023-11-20', 'In Progress', 3);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Quarterly Report Automation', '2023-04-01', '2023-05-15', 'Completed', 4);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Database Optimization', '2023-07-01', '2023-10-01', 'Planned', 5);

INSERT INTO project_tasks (project_id, title, description, due_date, estimated_hours, actual_hours, completed) VALUES (1, 'Refactor Auth', 'Rewrite authentication module', '2023-05-01', 40, 35, TRUE);
INSERT INTO project_tasks (project_id, title, description, due_date, estimated_hours, actual_hours, completed) VALUES (1, 'Data Migration', 'Migrate DB to AWS', '2023-08-01', 120, NULL, FALSE);
INSERT INTO project_tasks (project_id, title, description, due_date, estimated_hours, actual_hours, completed) VALUES (2, 'Scan Vulnerabilities', 'Run Nessus scans', '2023-07-15', 20, NULL, FALSE);
INSERT INTO project_tasks (project_id, title, description, due_date, estimated_hours, actual_hours, completed) VALUES (3, 'UI Mockups', 'Create new wireframes', '2023-03-30', 60, 55, TRUE);
INSERT INTO project_tasks (project_id, title, description, due_date, estimated_hours, actual_hours, completed) VALUES (4, 'Script Finance Report', 'Automate data fetch', '2023-04-30', 30, 30, TRUE);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Security Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 4, 'Designer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5, 5, 'Database Administrator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN source_module VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;