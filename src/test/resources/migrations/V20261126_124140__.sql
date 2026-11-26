DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS report_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE,
    founded_date DATE,
    industry_sector VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(15, 2),
    headquarters_address TEXT,
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    head_of_department_id INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    performance_rating INTEGER,
    is_remote BOOLEAN DEFAULT FALSE,
    office_desk_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    deadline_date DATE,
    project_status VARCHAR(50),
    estimated_budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER
);

CREATE ROLE analyst_role;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO report_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Global Tech', 'TX12345', 'Software');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 85000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (1, 'Alpha Initiative', '2023-01-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase One', '2023-06-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Developer');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Alpha Solutions', 'TX67890', 'Consulting');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (2, 'Strategy', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 95000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (2, 'Beta Expansion', '2023-02-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Market Analysis', '2023-07-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 2, 'Project Manager');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Beta Logistics', 'TX11223', 'Logistics');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (3, 'Operations', 750000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'Johnson', 'bob.johnson@example.com', 70000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (3, 'Supply Chain Opt', '2023-03-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Vendor Audit', '2023-08-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 3, 'Logistics Lead');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Gamma Retail', 'TX44556', 'Retail');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (4, 'Marketing', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Alice', 'Brown', 'alice.brown@example.com', 60000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (4, 'Brand Revamp', '2023-04-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (4, 'Campaign Launch', '2023-09-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 4, 'Creative Lead');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Delta Energy', 'TX77889', 'Energy');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (5, 'Production', 1000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.davis@example.com', 110000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (5, 'Green Grid', '2023-05-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (5, 'Site Prep', '2023-10-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 5, 'Site Engineer');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Epsilon Finance', 'TX99001', 'Finance');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (6, 'Audit', 400000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (6, 'David', 'Miller', 'david.miller@example.com', 120000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (6, 'Compliance Audit', '2023-06-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (6, 'Internal Review', '2023-11-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (6, 6, 'Auditor');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Zeta Healthcare', 'TX22334', 'Healthcare');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (7, 'Nursing', 600000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (7, 'Eve', 'Wilson', 'eve.wilson@example.com', 90000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (7, 'Patient Portal', '2023-07-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (7, 'Prototype', '2023-12-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (7, 7, 'Nursing Lead');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Eta Education', 'TX55667', 'Education');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (8, 'Curriculum', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (8, 'Frank', 'Moore', 'frank.moore@example.com', 55000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (8, 'Remote Learning', '2023-08-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (8, 'Testing', '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (8, 8, 'Course Developer');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Theta Media', 'TX88990', 'Media');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (9, 'Production', 350000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (9, 'Grace', 'Taylor', 'grace.taylor@example.com', 65000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (9, 'Series Launch', '2023-09-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (9, 'Filming', '2024-02-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (9, 9, 'Director');

INSERT INTO companies (name, tax_identifier, industry_sector) VALUES ('Iota Manufacturing', 'TX33445', 'Manufacturing');
INSERT INTO departments (company_id, name, budget_allocation) VALUES (10, 'Assembly', 900000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (10, 'Hank', 'Anderson', 'hank.anderson@example.com', 75000.00);
INSERT INTO projects (department_id, project_name, start_date) VALUES (10, 'Robotics Line', '2023-10-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (10, 'Installation', '2024-03-01');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (10, 10, 'Tech Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE