DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    role VARCHAR(50),
    phone_number VARCHAR(20),
    address VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    budget_allocated INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date DATE,
    role_on_project VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate INTEGER
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    evaluation_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(200),
    review_period_start DATE,
    review_period_end DATE
);
CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(255),
    resource_type VARCHAR(50),
    quantity INTEGER,
    last_maintained_date DATE,
    status VARCHAR(50)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN supplier VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employee_performance ALTER COLUMN evaluation_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN depreciation_rate FLOAT;
ALTER TABLE department_resources ADD COLUMN procurement_cost NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN disposal_date DATE;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating_on_project INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergy_info VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN linked_in_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE department_resources ADD COLUMN room_number VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN custodian_id INTEGER REFERENCES employees(id);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_spent_total INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_achievements TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN gate_review_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN extension_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE department_resources ADD COLUMN service_agreement_id VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE employee_performance ADD COLUMN next_review_due DATE;
ALTER TABLE employees ADD COLUMN office_key_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_signature_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(id);
ALTER TABLE project_assignments ADD COLUMN daily_standup_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_access VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN physical_condition_notes TEXT;
ALTER TABLE department_resources ADD COLUMN insurance_policy_number VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility_status VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN bonus_tier VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_office_stipend_amount NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN remote_policy_document_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN global_office_branch_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_audit_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE department_resources ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE department_resources ADD COLUMN eco_friendly_certification BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN core_value_alignment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN leadership_potential_score INTEGER;
ALTER TABLE employees ADD COLUMN employee_handbook_signed_date DATE;
ALTER TABLE employees ADD COLUMN non_disclosure_signed_date DATE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN vision_statement TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_list_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_level_override VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN last_inventory_check_date DATE;
ALTER TABLE department_resources ADD COLUMN inventory_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employee_performance ADD COLUMN quarterly_goals_achieved TEXT;
ALTER TABLE employee_performance ADD COLUMN development_plan_status VARCHAR(50);