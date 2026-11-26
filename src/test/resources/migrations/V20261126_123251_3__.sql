DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 250000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 150000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building E');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 95000, 1, 'Lead Architect');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2021-06-01', 60000, 2, 'Sales Associate');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Brown', 'bob.b@corp.com', '2022-02-10', 70000, 3, 'Content Manager');
INSERT INTO projects (title, description, start_date, status, manager_id, priority) VALUES ('Migration Alpha', 'Database upgrade', '2023-01-01', 'In Progress', 2, 1);
INSERT INTO projects (title, description, start_date, status, manager_id, priority) VALUES ('Q3 Campaign', 'Marketing blitz', '2023-07-01', 'Planned', 4, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema design', 1, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Data porting', 1, '2023-03-01', 80);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Social ads', 4, '2023-08-01', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Email blast', 4, '2023-09-01', 15);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Lead Marketer');
UPDATE departments SET budget = 600000 WHERE name = 'Engineering';
UPDATE employees SET salary = 90000 WHERE first_name = 'John' AND last_name = 'Doe';
UPDATE projects SET status = 'Completed' WHERE title = 'Migration Alpha';
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN email_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tag_labels TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license BOOLEAN;
ALTER TABLE departments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN software_stack TEXT;
ALTER TABLE projects ADD COLUMN client_industry VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bug_ticket_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN;
ALTER TABLE projects ADD COLUMN market_impact VARCHAR(255);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_service_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_review_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN temporary_access_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_date DATE;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN estimated_revenue NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contribution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_history TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE departments ADD COLUMN maintenance_team_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_hour NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_service_center BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN extra_allowance NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_duration_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE employees ADD COLUMN training_certifications TEXT;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_revocation_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_budget_share NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN estimated_memory_mb INTEGER;
ALTER TABLE projects ADD COLUMN strategic_goal_id INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN emergency_evacuation_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_level_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(50)