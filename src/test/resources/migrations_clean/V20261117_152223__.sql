DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_details (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    project_status VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    client_name VARCHAR(200),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES project_details(proj_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    completion_percentage SMALLINT,
    due_date DATE
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES project_details(proj_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_details TO developer_role;

INSERT INTO departments (dept_name, dept_code, location_city, budget) VALUES ('Engineering', 'ENG', 'Berlin', 500000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget) VALUES ('Human Resources', 'HR', 'Munich', 100000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget) VALUES ('Marketing', 'MKT', 'Hamburg', 250000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget) VALUES ('Sales', 'SLS', 'Frankfurt', 300000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget) VALUES ('Support', 'SUP', 'Cologne', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 65000, 1, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 70000, 2, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-07-12', 90000, 3, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Evan', 'Wright', 'evan@company.com', '2023-01-20', 55000, 4, 'Sales Rep');

INSERT INTO project_details (project_name, start_date, end_date, priority_level, project_status, budget_allocation, client_name, description) VALUES ('Database Migration', '2023-10-01', '2024-03-01', 1, 'In Progress', 50000.00, 'Global Corp', 'Migrate legacy data');
INSERT INTO project_details (project_name, start_date, end_date, priority_level, project_status, budget_allocation, client_name, description) VALUES ('Cloud Infrastructure', '2024-01-15', '2024-06-01', 2, 'Planned', 75000.00, 'Cloud Partners', 'Setup AWS env');
INSERT INTO project_details (project_name, start_date, end_date, priority_level, project_status, budget_allocation, client_name, description) VALUES ('Mobile App Redesign', '2023-12-01', '2024-04-01', 3, 'In Progress', 30000.00, 'App Solutions', 'Update UI');
INSERT INTO project_details (project_name, start_date, end_date, priority_level, project_status, budget_allocation, client_name, description) VALUES ('Internal Portal', '2024-02-01', '2024-09-01', 2, 'Planned', 40000.00, 'Internal IT', 'Refactor backend');
INSERT INTO project_details (project_name, start_date, end_date, priority_level, project_status, budget_allocation, client_name, description) VALUES ('Security Audit', '2024-03-01', '2024-05-01', 1, 'Planned', 20000.00, 'Security Firm', 'Audit systems');

INSERT INTO project_tasks (proj_id, task_title, assigned_to, estimated_hours, actual_hours, status, completion_percentage, due_date) VALUES (1, 'Schema Design', 1, 40, 35, 'Completed', 100, '2023-11-01');
INSERT INTO project_tasks (proj_id, task_title, assigned_to, estimated_hours, actual_hours, status, completion_percentage, due_date) VALUES (1, 'Data Import', 2, 80, 20, 'In Progress', 25, '2024-02-01');
INSERT INTO project_tasks (proj_id, task_title, assigned_to, estimated_hours, actual_hours, status, completion_percentage, due_date) VALUES (3, 'Wireframes', 4, 30, 30, 'Completed', 100, '2024-01-15');
INSERT INTO project_tasks (proj_id, task_title, assigned_to, estimated_hours, actual_hours, status, completion_percentage, due_date) VALUES (2, 'Network Config', 1, 50, 0, 'Planned', 0, '2024-03-01');
INSERT INTO project_tasks (proj_id, task_title, assigned_to, estimated_hours, actual_hours, status, completion_percentage, due_date) VALUES (4, 'Requirement Gathering', 3, 20, 5, 'In Progress', 20, '2024-02-28');

INSERT INTO employee_assignments (emp_id, proj_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO employee_assignments (emp_id, proj_id, role_description) VALUES (2, 1, 'Junior Developer');
INSERT INTO employee_assignments (emp_id, proj_id, role_description) VALUES (4, 3, 'Design Lead');
INSERT INTO employee_assignments (emp_id, proj_id, role_description) VALUES (3, 4, 'Project Coordinator');
INSERT INTO employee_assignments (emp_id, proj_id, role_description) VALUES (1, 2, 'System Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_details ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_details ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE project_details ADD COLUMN vendor_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN tech_stack_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE project_details ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_details ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN qa_approver_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_contact_emp_id INTEGER;
ALTER TABLE project_details ADD COLUMN phase_id INTEGER;
ALTER TABLE project_details ADD COLUMN stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN allocation_percentage NUMERIC(5,2);
ALTER TABLE employee_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN web_url VARCHAR(255);
ALTER TABLE project_details ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_details ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN issue_tracker_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN commit_hash VARCHAR(100);
ALTER TABLE employee_assignments ADD COLUMN notes TEXT;
ALTER TABLE employee_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN user_agent TEXT;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN category_id INTEGER;
ALTER TABLE project_details ADD COLUMN category_code VARCHAR(20);
ALTER TABLE project_details ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE employee_assignments ADD COLUMN rating INTEGER;
ALTER TABLE employee_assignments ADD COLUMN feedback TEXT;