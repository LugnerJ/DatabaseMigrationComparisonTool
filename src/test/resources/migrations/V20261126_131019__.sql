DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    allocation_percentage INTEGER
);

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 90000, 'Lead Architect');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 'Active', 1, 1, 'Migrate servers to cloud', 100000);
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup VPC', 101, '2023-02-01', TRUE, 40, 35, 'Initial network setup complete', 1);
INSERT INTO project_assignments VALUES (1001, 101, 5001, 'Developer', '2023-01-02', TRUE, 'Core developer', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN final_approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN maintenance_plan_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN quarterly_report_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN stakeholder_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_contact_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resource_dependency_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN remote_work_ratio NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE employees ADD COLUMN primary_skill_id INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_allocation INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employees ADD COLUMN secondary_skill_id INTEGER;
ALTER TABLE departments ADD COLUMN ventilation_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_satisfaction_score NUMERIC(4,2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN keycard_access_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_tracker_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN sabbatical_days_used INTEGER;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN water_consumption_index NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN legal_clearance_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN task_management_tool_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE departments ADD COLUMN electricity_meter_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN marketing_budget_allocation INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN internet_bandwidth_mbps INTEGER;
ALTER TABLE projects ADD COLUMN architecture_diagram_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN security_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN badge_color_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN customer_support_ticket_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN devops_pipeline_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN floor_load_capacity_kg INTEGER;
ALTER TABLE projects ADD COLUMN prototype_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN refactoring_priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN mentorship_assigned_to_id INTEGER;
ALTER TABLE employees ADD COLUMN retirement_age_target INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN public_relations_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN technical_debt_interest_rate NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN ergonomic_chair_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_registration VARCHAR(50);
ALTER TABLE departments ADD COLUMN conference_room_max_occupancy INTEGER;
ALTER TABLE projects ADD COLUMN internationalization_supported BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN localization_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workstation_id VARCHAR(50)