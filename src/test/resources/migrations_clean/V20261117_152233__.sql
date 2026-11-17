DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    client_name VARCHAR(255),
    internal_code VARCHAR(50),
    tags TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob.jones@example.com', 2, 65000);
INSERT INTO projects (title, start_date, end_date, manager_id, priority, status) VALUES ('Database Migration', '2024-01-01', '2024-06-01', 1, 1, 'In Progress');
INSERT INTO project_metadata (project_id, client_name, internal_code, tags) VALUES (1, 'Global Corp', 'GC-2024-001', 'priority,infrastructure');
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (1, 'Schema Design', 1, '2024-02-01 17:00:00', 100);
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (1, 'Data Migration Scripting', 1, '2024-03-01 17:00:00', 50);
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (1, 'Security Audit', 2, '2024-04-01 17:00:00', 0);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Developer', 400);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'QA Engineer', 200);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', 3, 55000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana.prince@example.com', 4, 95000);
INSERT INTO projects (title, start_date, end_date, manager_id, priority, status) VALUES ('Cloud Migration', '2024-07-01', '2024-12-31', 2, 2, 'Planned');
INSERT INTO project_metadata (project_id, client_name, internal_code, tags) VALUES (2, 'Local Enterprise', 'LE-2024-002', 'cloud,migration');
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (2, 'Initial Assessment', 2, '2024-07-15 17:00:00', 0);
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (2, 'Architecture Planning', 2, '2024-08-01 17:00:00', 0);
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (2, 'Migration Execution', 1, '2024-11-01 17:00:00', 0);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Project Manager', 500);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 1, 'Lead Consultant', 300);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('IT Support', 'Building F', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Adams', 'eve.adams@example.com', 5, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Castle', 'frank.castle@example.com', 6, 45000);
INSERT INTO projects (title, start_date, end_date, manager_id, priority, status) VALUES ('System Maintenance', '2024-01-01', '2024-12-31', 1, 3, 'Ongoing');
INSERT INTO project_metadata (project_id, client_name, internal_code, tags) VALUES (3, 'Internal', 'INT-2024-001', 'maintenance,infrastructure');
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (3, 'Patching Servers', 1, '2024-03-31 17:00:00', 25);
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (3, 'Network Optimization', 2, '2024-06-30 17:00:00', 10);
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, completion_percentage) VALUES (3, 'Backup Validation', 1, '2024-09-30 17:00:00', 0);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 1, 'System Architect', 150);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 2, 'Support Specialist', 150);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN street_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocking_issues TEXT;
ALTER TABLE project_assignments ADD COLUMN working_mode VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE project_tasks ADD COLUMN related_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN accounting_gl_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN archivation_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_repetitive BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN sub_unit_of INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN log_time_total INTERVAL;
ALTER TABLE project_assignments ADD COLUMN contract_ref_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_color_hex VARCHAR(7);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN qms_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN custom_meta_data TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_priority INTEGER;
ALTER TABLE departments ADD COLUMN supply_chain_tier INTEGER;
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN computer_asset_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_sla_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sub_contractor_company VARCHAR(255)