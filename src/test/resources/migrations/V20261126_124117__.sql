DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS company_assets;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_base NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    project_priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_details(project_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100
);
CREATE TABLE employee_performance (
    report_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    performance_score INTEGER,
    feedback_text TEXT,
    reviewer_emp_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100),
    asset_type VARCHAR(50),
    purchase_cost NUMERIC(12, 2),
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    depreciation_rate NUMERIC(5, 2)
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_details TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
GRANT SELECT ON employees TO project_lead;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 1200000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Sales', 'Building C', 2500000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary_base) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary_base) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary_base) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 1, 105000.00);
INSERT INTO project_details (project_title, start_date, estimated_end_date, project_priority, manager_id) VALUES ('System Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO project_details (project_title, start_date, estimated_end_date, project_priority, manager_id) VALUES ('Cloud Infrastructure', '2024-02-15', '2024-08-30', 2, 3);
INSERT INTO project_assignments (emp_id, project_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (emp_id, project_id, role_description, allocation_percentage) VALUES (3, 1, 'Developer', 50);
INSERT INTO project_assignments (emp_id, project_id, role_description, allocation_percentage) VALUES (3, 2, 'Cloud Specialist', 50);
INSERT INTO employee_performance (emp_id, review_date, performance_score, feedback_text, reviewer_emp_id) VALUES (1, '2023-12-15', 5, 'Excellent performance on migration project.', 1);
INSERT INTO employee_performance (emp_id, review_date, performance_score, feedback_text, reviewer_emp_id) VALUES (3, '2023-12-20', 4, 'Strong technical skills.', 1);
INSERT INTO company_assets (asset_name, asset_type, purchase_cost, assigned_to_emp_id, depreciation_rate) VALUES ('Laptop-Pro-001', 'Hardware', 2500.00, 1, 0.20);
INSERT INTO company_assets (asset_name, asset_type, purchase_cost, assigned_to_emp_id, depreciation_rate) VALUES ('Laptop-Standard-002', 'Hardware', 1200.00, 2, 0.25);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_details ADD COLUMN status VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE company_assets ADD COLUMN acquisition_date DATE;
ALTER TABLE company_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_details ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE company_assets ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_details ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE company_assets ADD COLUMN is_assigned BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN is_completed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(30);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_details ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN purchase_order_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_details ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN model_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN task_list TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_details ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE company_assets ADD COLUMN software_version VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_setting_text TEXT;
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE project_details ADD COLUMN milestone_count INTEGER;
ALTER TABLE company_assets ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employee_performance ADD COLUMN summary_notes TEXT;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN meeting_room_available BOOLEAN DEFAULT TRUE;
ALTER TABLE project_details ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN task_assigned_date DATE;
ALTER TABLE employee_performance ADD COLUMN final_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_log TEXT;
ALTER TABLE project_details ADD COLUMN stakeholder_list TEXT;
ALTER TABLE company_assets ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE employee_performance ADD COLUMN review_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN martial_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_details ADD COLUMN methodology VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN disposal_date DATE;
ALTER TABLE project_assignments ADD COLUMN client_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE project_details ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN location_area VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN deliverables_submitted BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN manager_signature VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN project_count INTEGER;
ALTER TABLE project_details ADD COLUMN completion_percentage INTEGER;
ALTER TABLE company_assets ADD COLUMN lifecycle_status VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN core_value_rating INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_details ADD COLUMN client_name VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN user_manual_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN cost_allocation NUMERIC(12,2);
ALTER TABLE employee_performance ADD COLUMN disciplinary_record BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(20);
ALTER TABLE project_details ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE company_assets ADD COLUMN custom_metadata TEXT;
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_number VARCHAR(10);
ALTER TABLE project_details ADD COLUMN project_charter_url VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN last_audit_date DATE;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE employee_performance ADD COLUMN feedback_visibility VARCHAR(20);