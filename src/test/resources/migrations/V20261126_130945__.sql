DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_contacts;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS finance_auditor;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_contacts (
    contact_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_phone VARCHAR(20),
    address_line1 VARCHAR(255)
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    description TEXT,
    priority_level INTEGER,
    internal_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO hr_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO finance_auditor;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Finance', 'Building E', 200000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 2, 72000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@company.com', '2019-07-10', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Emily', 'Davis', 'emily.davis@company.com', '2022-11-05', 3, 68000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Michael', 'Wilson', 'michael.wilson@company.com', '2023-02-14', 4, 75000.00);
INSERT INTO projects (proj_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 'Active');
INSERT INTO projects (proj_name, start_date, end_date, status) VALUES ('Mobile App Redesign', '2023-08-01', '2024-02-01', 'In Progress');
INSERT INTO projects (proj_name, start_date, end_date, status) VALUES ('Security Audit', '2024-01-01', '2024-03-01', 'Planning');
INSERT INTO projects (proj_name, start_date, end_date, status) VALUES ('Data Warehouse', '2023-09-01', '2024-09-01', 'Active');
INSERT INTO projects (proj_name, start_date, end_date, status) VALUES ('Brand Refresh', '2024-02-15', '2024-05-15', 'Planning');
INSERT INTO project_details (proj_id, description, priority_level, internal_notes) VALUES (1, 'Migrate all servers to AWS', 1, 'Urgent deadline');
INSERT INTO project_details (proj_id, description, priority_level, internal_notes) VALUES (2, 'Update UI components', 2, 'Pending design approval');
INSERT INTO project_details (proj_id, description, priority_level, internal_notes) VALUES (3, 'Full pen test on system', 1, 'Consultant needed');
INSERT INTO project_details (proj_id, description, priority_level, internal_notes) VALUES (4, 'Consolidate legacy databases', 3, 'High complexity');
INSERT INTO project_details (proj_id, description, priority_level, internal_notes) VALUES (5, 'New company logo and assets', 4, 'Marketing led');
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (1, 1, 'Lead Architect', 120);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (2, 2, 'UI Designer', 80);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (3, 1, 'Cloud Engineer', 100);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (4, 5, 'Marketing Analyst', 60);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (5, 2, 'Project Manager', 40);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_estimate DECIMAL(15, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE employee_contacts ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employee_contacts ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employee_contacts ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_contacts ADD COLUMN country VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_details ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_details ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_details ADD COLUMN stakeholders VARCHAR(255);
ALTER TABLE project_details ADD COLUMN budget_tracking DECIMAL(15, 2);
ALTER TABLE project_details ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(150);
ALTER TABLE projects ADD COLUMN requirements_document_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
ALTER TABLE employee_contacts ADD COLUMN Skype_Handle VARCHAR(100);
ALTER TABLE employee_contacts ADD COLUMN LinkedIn_Profile VARCHAR(255);
ALTER TABLE employee_contacts ADD COLUMN GitHub_Handle VARCHAR(100);
ALTER TABLE employee_contacts ADD COLUMN Slack_Username VARCHAR(100);
ALTER TABLE employee_contacts ADD COLUMN Personal_Website VARCHAR(255);