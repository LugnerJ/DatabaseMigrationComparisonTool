DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    manager_id INTEGER,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    deadline DATE,
    estimated_hours INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER,
    task_id INTEGER,
    assignment_date DATE,
    role_description VARCHAR(255),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (task_id) REFERENCES tasks(task_id)
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate INTEGER;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 200000.00, 'Building B', 'MKT-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 150000.00, 'Building C', 'SLS-001');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000, '555-0101');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (1, 'Bob', 'Johnson', 'bob@example.com', '2021-03-22', 78000, '555-0102');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (2, 'Charlie', 'Davis', 'charlie@example.com', '2019-11-05', 65000, '555-0103');
INSERT INTO projects (title, description, start_date, end_date, budget_allocation, manager_id, progress_percentage) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-06-01', '2024-06-01', 100000, 1, 45);
INSERT INTO projects (title, description, start_date, end_date, budget_allocation, manager_id, progress_percentage) VALUES ('New Website', 'Redesign customer portal', '2023-08-01', '2023-12-01', 50000, 2, 80);
INSERT INTO tasks (project_id, task_name, status, priority, deadline, estimated_hours, complexity_score) VALUES (1, 'Database Analysis', 'In-Progress', 1, '2023-09-01', 40, 5);
INSERT INTO tasks (project_id, task_name, status, priority, deadline, estimated_hours, complexity_score) VALUES (1, 'IAM Configuration', 'Pending', 2, '2023-10-01', 60, 8);
INSERT INTO tasks (project_id, task_name, status, priority, deadline, estimated_hours, complexity_score) VALUES (2, 'UI Prototyping', 'Completed', 1, '2023-08-15', 20, 3);
INSERT INTO project_assignments (employee_id, task_id, assignment_date, role_description, hourly_rate) VALUES (1, 1, '2023-06-05', 'Lead Architect', 150);
INSERT INTO project_assignments (employee_id, task_id, assignment_date, role_description, hourly_rate) VALUES (2, 2, '2023-06-06', 'Security Specialist', 120);
INSERT INTO project_assignments (employee_id, task_id, assignment_date, role_description, hourly_rate) VALUES (3, 3, '2023-08-02', 'Designer', 100);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
UPDATE departments SET contact_person = 'Manager A' WHERE name = 'Engineering';
UPDATE departments SET contact_person = 'Manager B' WHERE name = 'Marketing';
UPDATE employees SET office_room = '101' WHERE employee_id = 1;
UPDATE projects SET priority_level = 'High' WHERE project_id = 1;
UPDATE projects SET priority_level = 'Medium' WHERE project_id = 2;
UPDATE tasks SET notes = 'Focus on normalization' WHERE task_id = 1;
UPDATE tasks SET notes = 'Must follow compliance' WHERE task_id = 2;
UPDATE tasks SET notes = 'Mobile friendly' WHERE task_id = 3;
UPDATE project_assignments SET hours_worked = 35 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_worked = 20 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_worked = 15 WHERE assignment_id = 3;
ALTER TABLE departments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
UPDATE project_assignments SET is_approved = TRUE WHERE assignment_id = 1;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;
UPDATE employees SET middle_name = 'James' WHERE employee_id = 1;
ALTER TABLE departments ADD COLUMN site_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_report_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_review_required BOOLEAN DEFAULT FALSE;
UPDATE departments SET site_region = 'North America' WHERE department_id = 1;
UPDATE departments SET site_region = 'Europe' WHERE department_id = 2;
UPDATE projects SET status_report_url = 'https://reports.internal/project1' WHERE project_id = 1;
UPDATE tasks SET assigned_manager_id = 1 WHERE task_id = 1;
UPDATE tasks SET assigned_manager_id = 2 WHERE task_id = 2;
UPDATE project_assignments SET internal_review_required = TRUE WHERE assignment_id = 1;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
UPDATE employees SET certifications = 'AWS Architect, PMP' WHERE employee_id = 1;
UPDATE projects SET quality_assurance_code = 'QA-2023' WHERE project_id = 1;
UPDATE project_assignments SET feedback = 'Excellent performance' WHERE assignment_id = 1;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date DATE;
UPDATE departments SET foundation_year = 2000 WHERE department_id = 1;
UPDATE projects SET stakeholder_list = 'John Doe, Jane Roe' WHERE project_id = 1;
UPDATE project_assignments SET manager_approval_date = '2023-06-10' WHERE assignment_id = 1;
ALTER TABLE departments ADD COLUMN email_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN penalty_rate NUMERIC(10,2);
UPDATE departments SET email_contact = 'eng@company.com' WHERE department_id = 1;
UPDATE projects SET methodology = 'Agile' WHERE project_id = 1;
UPDATE project_assignments SET penalty_rate = 0.05 WHERE assignment_id = 2;
ALTER TABLE departments ADD COLUMN branch_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE project_assignments ADD COLUMN time_off_taken INTEGER;
UPDATE departments SET branch_code = 'BR-01' WHERE department_id = 1;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 1;
UPDATE tasks SET resolution_steps = 'Perform SQL dump' WHERE task_id = 1;
UPDATE project_assignments SET time_off_taken = 0 WHERE assignment_id = 1;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN archival_date DATE;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
UPDATE departments SET tax_id_number = 'TX-999-001' WHERE department_id = 1;
UPDATE projects SET currency = 'USD' WHERE project_id = 1;
UPDATE project_assignments SET billing_code = 'BILL-2023' WHERE assignment_id = 1;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_level_id INTEGER;
UPDATE departments SET operating_hours = '09:00-17:00' WHERE department_id = 1;
UPDATE projects SET launch_phase = 'Beta' WHERE project_id = 1;
UPDATE tasks SET verification_status = 'Verified' WHERE task_id = 1;
UPDATE project_assignments SET resource_level_id = 1 WHERE assignment_id = 1;