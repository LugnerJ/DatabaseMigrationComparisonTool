DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    reports_to_id INT REFERENCES employees(employee_id),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to_id INT REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON departments, employees, projects, project_tasks, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_tasks, project_assignments TO manager_user;
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'New York', 5000000, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Marketing', 'Chicago', 2000000, 'Bob Jones');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Roe', 'jane.roe@corp.com', '2021-03-22', 92000, 'Staff Engineer');
INSERT INTO projects (department_id, name, description, start_date, status, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-05-01', 'In Progress', 1);
INSERT INTO projects (department_id, name, description, start_date, status, priority) VALUES (2, 'Q3 Campaign', 'Q3 Social Media Launch', '2023-06-01', 'Planned', 2);
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, details) VALUES (1, 'Setup VPC', 1, '2023-06-15', 'Configure private subnets');
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, details) VALUES (1, 'Migrate DB', 2, '2023-07-01', 'Use pg_dump/pg_restore');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Database Admin', 120);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_to_date NUMERIC(15, 2) DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
INSERT INTO departments (name, location, budget, manager_name, department_code) VALUES ('Sales', 'SF', 1000000, 'Charlie Brown', 'SALES01');
INSERT INTO departments (name, location, budget, manager_name, department_code) VALUES ('HR', 'Austin', 500000, 'Diana Prince', 'HR001');
INSERT INTO departments (name, location, budget, manager_name, department_code) VALUES ('Finance', 'NY', 1500000, 'Edward Nigma', 'FIN001');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Frank', 'Castle', 'frank.c@corp.com', 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (4, 'Grace', 'Hopper', 'grace.h@corp.com', 'Director');
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage) VALUES (3, 'New CRM', 'Implement Salesforce', '2023-08-01', 'Planned', 1, 0);
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage) VALUES (4, 'Talent Portal', 'New hiring interface', '2023-09-01', 'Planned', 2, 0);
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours) VALUES (3, 'Vendor Selection', 3, '2023-09-15', 40);
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours) VALUES (4, 'UX Design', 4, '2023-10-01', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 3, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (4, 4, 'Owner', 80);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, location, budget, manager_name, department_code, region) VALUES ('IT Support', 'Remote', 300000, 'Guy Fieri', 'IT001', 'Global');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (5, 'Hank', 'Pym', 'hank.p@corp.com', 'Lead IT');
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage) VALUES (5, 'Password Policy', 'Update security', '2023-10-01', 'Active', 1, 10);
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours, is_flagged) VALUES (5, 'Reset Passwords', 5, '2023-11-01', 20, TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (5, 5, 'Coordinator', 20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
INSERT INTO departments (name, location, budget, manager_name, department_code, region, tax_id) VALUES ('Legal', 'Washington', 750000, 'Matt Murdock', 'LEG001', 'East', 'TAX999');
INSERT INTO employees (department_id, first_name, last_name, email, job_title, certification_date) VALUES (6, 'Karen', 'Page', 'karen.p@corp.com', 'Lawyer', '2023-01-01');
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage, internal_code) VALUES (6, 'Compliance Audit', 'Annual Legal Review', '2023-11-01', 'Active', 1, 5, 'AUD-2023');
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours, priority_level) VALUES (6, 'Draft Contracts', 6, '2023-12-01', 100, 1);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, note) VALUES (6, 6, 'Reviewer', 100, 'Priority Task');
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN department_approval_needed BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, location, budget, manager_name, department_code, region, tax_id, department_type) VALUES ('R&D', 'Lab', 2000000, 'Bruce Banner', 'RD001', 'West', 'TAX888', 'Research');
INSERT INTO employees (department_id, first_name, last_name, email, job_title, certification_date, skill_set) VALUES (7, 'Tony', 'Stark', 'tony.s@corp.com', 'Lead Scientist', '2022-01-01', 'Physics,Engineering');
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage, internal_code, category) VALUES (7, 'Arc Reactor', 'Renewable Energy', '2023-12-01', 'Research', 1, 1, 'ARC-001', 'Innovation');
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours, priority_level, phase_name) VALUES (7, 'Simulation', 7, '2024-01-01', 500, 1, 'Development');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, note, department_approval_needed) VALUES (7, 7, 'Lead Researcher', 500, 'Critical Path', TRUE);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN headcount_limit INT;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN access_level INT DEFAULT 1;
INSERT INTO departments (name, location, budget, manager_name, department_code, region, tax_id, department_type, headcount_limit) VALUES ('Operations', 'Factory', 4000000, 'Steve Rogers', 'OPS001', 'Central', 'TAX777', 'Logistics', 100);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, certification_date, skill_set) VALUES (8, 'Natasha', 'Romanoff', 'nat.r@corp.com', 'Ops Manager', '2022-06-01', 'Security,Logistics');
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage, internal_code, category, business_unit) VALUES (8, 'Facility Upgrade', 'Modernize plant', '2024-01-01', 'Active', 2, 0, 'OPS-99', 'Ops', 'Factory');
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours, priority_level, phase_name, dependencies) VALUES (8, 'Facility Assessment', 8, '2024-02-01', 200, 2, 'Discovery', 'None');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, note, department_approval_needed, access_level) VALUES (8, 8, 'Manager', 200, 'Plant overhaul', TRUE, 5);
ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_worked INT DEFAULT 0;
INSERT INTO departments (name, location, budget, manager_name, department_code, region, tax_id, department_type, headcount_limit, is_subsidiary) VALUES ('External', 'Offshore', 100000, 'Nick Fury', 'EXT001', 'Global', 'TAX666', 'Consulting', 10, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, certification_date, skill_set, emergency_contact) VALUES (9, 'Maria', 'Hill', 'maria.h@corp.com', 'Coordinator', '2023-01-01', 'Management', 'Coulson');
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage, internal_code, category, business_unit, sponsor_email) VALUES (9, 'Secret Project', 'Classified', '2024-01-01', 'Planning', 1, 0, 'S-01', 'Security', 'Ops', 'nick@corp.com');
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours, priority_level, phase_name, dependencies, archived) VALUES (9, 'Gather Data', 9, '2024-03-01', 50, 1, 'Planning', 'None', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, note, department_approval_needed, access_level, hours_worked) VALUES (9, 9, 'Lead', 50, 'Highly Classified', TRUE, 10, 5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT DEFAULT 0;
INSERT INTO departments (name, location, budget, manager_name, department_code, region, tax_id, department_type, headcount_limit, is_subsidiary, establishment_date) VALUES ('Testing', 'Lab2', 500000, 'Scott Lang', 'TEST001', 'West', 'TAX555', 'Quality', 50, FALSE, '2023-01-01');
INSERT INTO employees (department_id, first_name, last_name, email, job_title, certification_date, skill_set, emergency_contact, preferred_name) VALUES (10, 'Hope', 'VanDyne', 'hope.v@corp.com', 'QA Lead', '2023-01-01', 'QA', 'Hank Pym', 'Wasp');
INSERT INTO projects (department_id, name, description, start_date, status, priority, progress_percentage, internal_code, category, business_unit, sponsor_email, risk_level) VALUES (10, 'Bug Hunt', 'System wide testing', '2024-02-01', 'Active', 1, 5, 'BUG-01', 'QA', 'Engineering', 'hope@corp.com', 'Low');
INSERT INTO project_tasks (project_id, title, assigned_to_id, due_date, estimated_hours, priority_level, phase_name, dependencies, archived, quality_gate_passed) VALUES (10, 'Unit Tests', 10, '2024-04-01', 300, 1, 'QA', 'None', FALSE, FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, note, department_approval_needed, access_level, hours_worked, performance_rating) VALUES (10, 10, 'Lead', 300, 'Routine', FALSE, 3, 10, 5);