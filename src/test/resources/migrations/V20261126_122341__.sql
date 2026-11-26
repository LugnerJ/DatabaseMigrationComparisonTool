DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (project_id, project_name, dept_id, start_date, priority_level) VALUES (501, 'Cloud Migration', 1, '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, dept_id, start_date, priority_level) VALUES (502, 'AI Research', 1, '2023-06-01', 2);
INSERT INTO project_members (member_id, project_id, emp_id, role_description, joined_date) VALUES (1, 501, 101, 'Lead Architect', '2023-01-05');
INSERT INTO project_members (member_id, project_id, emp_id, role_description, joined_date) VALUES (2, 501, 102, 'Developer', '2023-01-10');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to, status) VALUES (1001, 501, 'Setup VPC', 40, 101, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to, status) VALUES (1002, 501, 'Migrate DB', 80, 102, 'In Progress');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_members ADD COLUMN sub_team_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_workspace_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_balance INTEGER;
ALTER TABLE projects ADD COLUMN phase_gates_passed INTEGER;
ALTER TABLE project_members ADD COLUMN workload_factor NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_plan_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN lease_expiration_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE projects ADD COLUMN agile_methodology_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_office_allowance_amount INTEGER;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_contractor_count INTEGER;
ALTER TABLE project_members ADD COLUMN project_contribution_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN waste_management_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN scalability_metric_target INTEGER;
ALTER TABLE project_tasks ADD COLUMN bug_fix_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN security_patrol_required BOOLEAN;
ALTER TABLE employees ADD COLUMN educational_degree_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_filing_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN mentorship_assigned_to INTEGER;
ALTER TABLE departments ADD COLUMN furniture_type_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN transit_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_dependency_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_testing_coverage_percent INTEGER;
ALTER TABLE departments ADD COLUMN cafeteria_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN integration_points_count INTEGER;
ALTER TABLE project_members ADD COLUMN attendance_reliability_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions_note TEXT;
ALTER TABLE projects ADD COLUMN data_privacy_impact_assessment_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_temperature_threshold INTEGER;
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN brand_identity_compliance_check BOOLEAN;
ALTER TABLE project_members ADD COLUMN cross_functional_experience_years INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_service_contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_vision_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN recycling_bin_count INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours_annual_goal INTEGER;
ALTER TABLE projects ADD COLUMN carbon_footprint_estimate_kg NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN skill_set_primary_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_training_completed_date DATE;
ALTER TABLE employees ADD COLUMN professional_society_membership_count INTEGER;
ALTER TABLE projects ADD COLUMN archival_policy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_multiplier NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN access_card_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN mentorship_program_participation_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN competitive_advantage_analysis_text TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type_code VARCHAR(10)