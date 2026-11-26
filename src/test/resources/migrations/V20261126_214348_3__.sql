DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    description TEXT,
    total_allocation INTEGER DEFAULT 0,
    target_kpi_value NUMERIC(10, 3)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    hours_actual INTEGER DEFAULT 0,
    complexity_level INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('HR', 'HRD', 'Building C', 150000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Finance', 'FIN', 'Building E', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-15', 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2019-06-20', 65000, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 4, '2022-09-01', 85000, 'Sales Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Edward', 'Norton', 'edward@company.com', 5, '2018-11-12', 90000, 'Financial Analyst');

INSERT INTO projects (name, department_id, start_date, status, priority, description) VALUES ('System Migration', 1, '2023-01-01', 'In Progress', 1, 'Migrating core infrastructure');
INSERT INTO projects (name, department_id, start_date, status, priority, description) VALUES ('Q1 Branding', 2, '2023-02-01', 'Planned', 2, 'New brand identity rollout');
INSERT INTO projects (name, department_id, start_date, status, priority, description) VALUES ('Payroll Audit', 5, '2023-03-01', 'Completed', 1, 'Annual financial audit');

INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, hours_estimated, complexity_level) VALUES (1, 1, 'Database Schema Design', '2023-01-15', 40, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, hours_estimated, complexity_level) VALUES (1, 1, 'Data Migration Script', '2023-01-30', 80, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, hours_estimated, complexity_level) VALUES (2, 2, 'Market Research', '2023-02-15', 20, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, hours_estimated, complexity_level) VALUES (2, 2, 'Drafting Copy', '2023-02-28', 30, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, hours_estimated, complexity_level) VALUES (3, 5, 'Record Collection', '2023-03-10', 15, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, hours_estimated, complexity_level) VALUES (3, 5, 'Variance Analysis', '2023-03-20', 25, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN legal_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN lifecycle_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN innovation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_assigned BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN wifi_zone_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN recurring_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN frequency_days INTEGER;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN key_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsorship_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN affiliate_partner_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN file_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN software_tool_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN hvac_maintenance_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergic_reactions TEXT;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_privacy_compliance_check BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_priority_weight NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN emergency_evacuation_route VARCHAR(20);
ALTER TABLE departments ADD COLUMN visitor_capacity INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN contingency_fund_percent NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN external_audit_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_training_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN last_inspection_date DATE;
ALTER TABLE employees ADD COLUMN travel_preference_seat VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE projects ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_contract_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type_id VARCHAR(20)