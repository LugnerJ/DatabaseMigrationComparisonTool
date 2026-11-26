DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    department_head_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    status VARCHAR(20),
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    total_budget NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    target_date DATE,
    completion_percentage INTEGER,
    description TEXT,
    notes TEXT
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    purchase_date DATE,
    maintenance_interval_days INTEGER
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    assigned_date DATE,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    efficiency_score INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN region_code INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated_weekly INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN last_service_date DATE;
ALTER TABLE employee_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN current_phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN physical_location VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_skill_used VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(50);
ALTER TABLE projects ADD COLUMN contractual_penalty NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN critical_path_flag BOOLEAN;
ALTER TABLE department_resources ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN secondary_skill_used VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_color_code VARCHAR(7);
ALTER TABLE department_resources ADD COLUMN lifecycle_status VARCHAR(30);
ALTER TABLE employee_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN military_service_history BOOLEAN;
ALTER TABLE projects ADD COLUMN industry_segment VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN associated_document_url TEXT;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_impact_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE department_resources ADD COLUMN replacement_cost NUMERIC(15, 2);
ALTER TABLE employee_tasks ADD COLUMN completion_confirmation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE projects ADD COLUMN research_phase_indicator VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE department_resources ADD COLUMN vendor_contact_email VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN auto_escalation_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN override_access_granted BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_cycle_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_goals_achieved BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;
ALTER TABLE department_resources ADD COLUMN power_consumption_watts INTEGER;
ALTER TABLE employee_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN patent_pending_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN penalty_for_delay NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN storage_temperature_celsius NUMERIC(5, 2);
ALTER TABLE employee_tasks ADD COLUMN client_visibility_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_expiry_date DATE;
ALTER TABLE departments ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN public_disclosure_date DATE;
ALTER TABLE project_milestones ADD COLUMN internal_priority_index INTEGER;
ALTER TABLE department_resources ADD COLUMN warranty_expiry_date DATE;
ALTER TABLE employee_tasks ADD COLUMN internal_notes_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_type_code VARCHAR(10);