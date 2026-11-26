DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE,
    role_title VARCHAR(100),
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_assigned VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 72000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Robert', 'Brown', 'robert.b@corp.com', 1, '2019-11-10', 95000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Emily', 'Davis', 'emily.d@corp.com', 3, '2022-05-01', 65000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Michael', 'Wilson', 'm.wilson@corp.com', 4, '2018-08-12', 105000, 'active');

INSERT INTO projects (project_name, start_date, end_date, status, manager_id, priority_level) VALUES ('Database Migration', '2024-01-01', '2024-12-31', 'in-progress', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id, priority_level) VALUES ('Market Research', '2024-02-01', '2024-06-30', 'planning', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id, priority_level) VALUES ('HR System Upgrade', '2024-03-01', '2024-09-01', 'pending', 4, 3);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Design', 'Create core tables', 1, '2024-02-01', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Migration', 'Script data moves', 3, '2024-03-01', 80);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (2, 'Survey Distribution', 'Send surveys to leads', 2, '2024-04-01', 20);

INSERT INTO team_members (employee_id, role_title, access_level) VALUES (1, 'Lead Engineer', 5);
INSERT INTO team_members (employee_id, role_title, access_level) VALUES (2, 'Analyst', 3);
INSERT INTO team_members (employee_id, role_title, access_level) VALUES (3, 'Senior Dev', 4);

INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 3, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (2, 2, 'Lead Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE team_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE team_members ADD COLUMN skills TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE team_members ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_grade INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE team_members ADD COLUMN last_performance_review_date DATE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE team_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id_internal VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_client_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE team_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN passport_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN board_approval_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE team_members ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN previous_employer_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automated_deployment_enabled BOOLEAN;
ALTER TABLE team_members ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN clearance_expiry_date DATE;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE tasks ADD COLUMN debug_log_reference VARCHAR(255);
ALTER TABLE team_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE team_members ADD COLUMN language_proficiencies VARCHAR(255);
ALTER TABLE departments ADD COLUMN strategic_goal_id INTEGER;
ALTER TABLE employees ADD COLUMN local_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN rollback_plan_attached BOOLEAN;
ALTER TABLE team_members ADD COLUMN hobbies_for_team_building VARCHAR(255);
ALTER TABLE departments ADD COLUMN total_staff_capacity INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN market_segment_focus VARCHAR(100);
ALTER TABLE tasks ADD COLUMN legacy_system_dependency_id INTEGER;
ALTER TABLE team_members ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE departments ADD COLUMN asset_value_total NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN gym_membership_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN public_relations_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE team_members ADD COLUMN social_media_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN supply_chain_tier INTEGER;
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN competitor_benchmarking_score INTEGER;
ALTER TABLE tasks ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE team_members ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN;
ALTER TABLE projects ADD COLUMN brand_alignment_index INTEGER;
ALTER TABLE tasks ADD COLUMN architecture_diagram_link VARCHAR(255);
ALTER TABLE team_members ADD COLUMN dietary_preference_id INTEGER;
ALTER TABLE departments ADD COLUMN waste_management_cert_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_handbook_signed_date DATE;
ALTER TABLE projects ADD COLUMN cross_functional_synergy_score INTEGER;
ALTER TABLE tasks ADD COLUMN devops_pipeline_name VARCHAR(100);
ALTER TABLE team_members ADD COLUMN home_office_allowance_claimed BOOLEAN;
ALTER TABLE departments ADD COLUMN carbon_footprint_units NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN disability_accommodation_needed BOOLEAN;
ALTER TABLE projects ADD COLUMN innovation_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_signoff_date DATE;
ALTER TABLE team_members ADD COLUMN professional_association_id VARCHAR(100)