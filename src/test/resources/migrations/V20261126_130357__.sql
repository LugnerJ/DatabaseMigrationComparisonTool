DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS junior_analyst;
DROP USER IF EXISTS senior_manager;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(50),
    established_date DATE,
    internal_code CHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    office_phone VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    technical_skill_score INTEGER,
    teamwork_score INTEGER,
    communication_score INTEGER,
    punctuality_score INTEGER,
    overall_rating NUMERIC(3, 2),
    reviewer_name VARCHAR(100),
    comments TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    quarter_code CHAR(2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    hours_allocated INTEGER,
    status VARCHAR(20),
    priority_level INTEGER,
    notes TEXT
);

CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER senior_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON employee_performance_metrics TO junior_analyst;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO junior_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO senior_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO senior_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance_metrics TO senior_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO senior_manager;

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN workspace_identifier VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_bracket_code INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;

ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN classification_tier VARCHAR(10);
ALTER TABLE departments ADD COLUMN mandatory_training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN project_capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN physical_access_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN secondary_budget_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN public_facing_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_officer_name VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_expenditure_actual NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN projected_completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN client_representative_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_approval_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN technology_stack_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN risk_factor_description TEXT;
ALTER TABLE project_assignments ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_frequency_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN quality_assurance_passed BOOLEAN;

ALTER TABLE employee_performance_metrics ADD COLUMN training_recommendation TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN achievement_awards_list TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN promotion_eligibility_status BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN salary_increase_recommended NUMERIC(5, 2);
ALTER TABLE employee_performance_metrics ADD COLUMN core_value_alignment_score INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN attendance_reliability_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance_metrics ADD COLUMN professional_development_goals TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN previous_review_comparison_note TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN key_contribution_highlight TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN performance_improvement_plan_active BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN disciplinary_note_attached BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN digital_signature_blob_reference VARCHAR(255)