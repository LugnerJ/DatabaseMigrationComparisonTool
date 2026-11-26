DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);
CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    efficiency_score INTEGER,
    quality_score INTEGER,
    feedback_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    start_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance_metrics TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_performance_metrics TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 92000, 1);
INSERT INTO projects (title, description, deadline, department_id, priority_level) VALUES ('Cloud Migration', 'Moving infrastructure to cloud', '2025-12-31', 1, 1);
INSERT INTO employee_performance_metrics (employee_id, review_date, efficiency_score, quality_score, feedback_notes) VALUES (1, '2023-06-01', 9, 8, 'Excellent work on the migration phase');
INSERT INTO project_assignments (project_id, employee_id, role_name, start_date) VALUES (1, 1, 'Lead Architect', '2024-01-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 40000;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employee_performance_metrics ALTER COLUMN efficiency_score SET DEFAULT 5;
ALTER TABLE employee_performance_metrics ALTER COLUMN quality_score SET DEFAULT 5;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employee_performance_metrics ADD COLUMN bonus_awarded BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_performance_metrics ADD COLUMN improvement_plan_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate_per_hour NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employee_performance_metrics ADD COLUMN self_assessment_text TEXT;
ALTER TABLE project_assignments ADD COLUMN task_list_summary TEXT;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employee_performance_metrics ADD COLUMN reviewer_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN reported_issue_count INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN rating_category VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_status_percent INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN performance_award_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cross_functional_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE employee_performance_metrics ADD COLUMN core_competency_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN validation_required BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN developmental_goal_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_weighting_index INTEGER;
ALTER TABLE departments ADD COLUMN building_maintenance_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE employee_performance_metrics ADD COLUMN compliance_training_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_phase_sequence INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN lateral_move_interest BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_rights_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_badge_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_assurance_checklist_url VARCHAR(500);
ALTER TABLE employee_performance_metrics ADD COLUMN leadership_potential_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_status_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN heating_system_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employee_performance_metrics ADD COLUMN remote_efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN dependency_on_external_vendors BOOLEAN;
ALTER TABLE departments ADD COLUMN cooling_system_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN next_review_due_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN last_safety_inspection_date DATE;
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN talent_pipeline_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_reallocation_date DATE;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN internal_skill_tags TEXT;
ALTER TABLE projects ADD COLUMN project_sustainability_certified BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_feedback_sentiment_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN target_platform_type VARCHAR(50);
ALTER TABLE employee_performance_metrics ADD COLUMN promotion_readiness_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_utilization_percent INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employees ADD COLUMN alternative_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(20);
ALTER TABLE employee_performance_metrics ADD COLUMN soft_skill_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN activity_stream_id VARCHAR(100)