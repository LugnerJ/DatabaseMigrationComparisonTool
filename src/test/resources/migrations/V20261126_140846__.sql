DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
CREATE TABLE users_audit (
    audit_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_performed VARCHAR(255),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building B', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Human Resources', 'Building A', 150000.00);
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 'Active');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 'Active');
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('UI Overhaul', '2023-06-01', '2023-09-01', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, priority_level) VALUES (1, 'Schema Design', 1, '2023-02-01', TRUE, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, priority_level) VALUES (1, 'Data Migration', 2, '2023-05-01', FALSE, 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, priority_level) VALUES (2, 'Design Mockups', 1, '2023-07-01', FALSE, 1);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Developer', 160);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Data Engineer', 120);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 'UI Consultant', 40);
INSERT INTO users_audit (username, action_performed) VALUES ('admin', 'Created tables');
INSERT INTO users_audit (username, action_performed) VALUES ('admin', 'Inserted seed data');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;
UPDATE project_tasks SET priority = 'High' WHERE priority_level = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE priority_level = 2;
UPDATE project_assignments SET start_date = '2023-01-01';
ALTER TABLE departments RENAME COLUMN office_location TO campus_location;
ALTER TABLE employee_details RENAME COLUMN status TO employment_status;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_title;
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE employee_details ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN estimated_hours TYPE NUMERIC(10, 2);
ALTER TABLE project_assignments ALTER COLUMN hours_allocated TYPE NUMERIC(10, 2);
ALTER TABLE employee_details ALTER COLUMN employment_status SET DEFAULT 'Full-time';
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employee_details ADD COLUMN job_grade INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachments_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN update_timestamp TIMESTAMP;
ALTER TABLE users_audit ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN evaluation_score NUMERIC(3, 1);
INSERT INTO users_audit (username, action_performed, session_id) VALUES ('admin', 'Cleanup of tables', 'SES-9999');
INSERT INTO users_audit (username, action_performed, session_id) VALUES ('admin', 'Final sync', 'SES-0000')