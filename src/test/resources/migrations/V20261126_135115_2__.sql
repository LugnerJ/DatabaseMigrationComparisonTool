DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT, INSERT ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON project_assignments TO junior_dev;
INSERT INTO departments (name, location, budget_limit) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, 1);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Database Migration', 'Migrate to PG16', '2023-10-01', 1, 'Active');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Schema Design', 1, 2, '2023-11-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Data Migration', 2, 2, '2023-12-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Security Audit', 1, 1, '2023-12-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Alpha Release', '2023-11-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Beta Release', '2024-01-15');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'DB Engineer', 120);
INSERT INTO departments (name, location, budget_limit) VALUES ('HR', 'Berlin', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000, 3);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Recruitment Automation', 'Simplify hiring', '2023-12-01', 1, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (2, 'Requirements', 3, 3, '2024-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (2, 'Drafting Workflow', 2, 3, '2024-03-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Process Map', '2024-02-15');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 3, 'HR Specialist', 80);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('David', 'Wilson', 'david@company.com', 65000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Eve', 'Davis', 'eve@company.com', 72000, 2);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('SEO Optimization', 'Rank better', '2024-01-01', 2, 'Active');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (3, 'Keyword Research', 1, 4, '2024-01-20');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (3, 'Content Update', 2, 5, '2024-02-20');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (3, 4, 'SEO Analyst', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (3, 5, 'Content Writer', 40);
INSERT INTO departments (name, location, budget_limit) VALUES ('Sales', 'Paris', 300000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Frank', 'Miller', 'frank@company.com', 80000, 4);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Grace', 'Taylor', 'grace@company.com', 82000, 4);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('CRM Integration', 'Connect sales tools', '2024-02-01', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (4, 'API Mapping', 1, 2, '2024-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (4, 'Data Sync', 2, 6, '2024-04-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (4, 6, 'Sales Support', 60);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (4, 7, 'Sales Coordinator', 60);
INSERT INTO departments (name, location, budget_limit) VALUES ('Support', 'Tokyo', 100000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Hank', 'Moore', 'hank@company.com', 55000, 5);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Ivy', 'White', 'ivy@company.com', 58000, 5);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Helpdesk Upgrade', 'New ticketing system', '2024-03-01', 1, 'Active');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (5, 'System Setup', 1, 8, '2024-03-15');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (5, 'Training', 2, 9, '2024-04-15');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (5, 8, 'Helpdesk Manager', 100);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (5, 9, 'Support Staff', 100);
INSERT INTO departments (name, location, budget_limit) VALUES ('Finance', 'Dublin', 400000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jack', 'Harris', 'jack@company.com', 92000, 6);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Kelly', 'Clark', 'kelly@company.com', 94000, 6);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Fiscal Report Automation', 'Automated tax files', '2024-04-01', 10, 'Active');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (6, 'Tax Logic', 1, 10, '2024-05-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (6, 'Automated PDF', 2, 11, '2024-06-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (6, 10, 'Financial Analyst', 200);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (6, 11, 'Senior Accountant', 200);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50) DEFAULT 'Junior';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DEPT-000';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_milestones ADD COLUMN delay_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN resource_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN location_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN evaluation_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reviewer_comments TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN next_action_item TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN policy_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_execution BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN escalation_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN timesheet_id INTEGER;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_milestones ADD COLUMN cross_reference_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN fleet_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_milestones ADD COLUMN regulatory_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_id_ref INTEGER;
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_date DATE;
ALTER TABLE project_milestones ADD COLUMN system_id_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50)