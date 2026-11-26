DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_code TEXT UNIQUE NOT NULL,
    project_description TEXT,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    feedback TEXT,
    reviewer_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_title TEXT,
    allocated_hours INTEGER,
    status_code TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    target_table TEXT,
    performed_by TEXT,
    timestamp_recorded TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_records TO hr_manager;
GRANT SELECT, INSERT ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
GRANT SELECT ON employee_records TO project_lead;
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO employee_records (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 85000.00);
INSERT INTO employee_records (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 2, 75000.00);
INSERT INTO project_metadata (project_code, project_description, start_date, estimated_end_date, priority_level) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_metadata (project_code, project_description, start_date, estimated_end_date, priority_level) VALUES ('PRJ-002', 'Mobile App Redesign', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_assignments (employee_id, project_id, role_title, allocated_hours, status_code) VALUES (1, 1, 'Lead Architect', 40, 'ACTIVE');
INSERT INTO employee_performance (employee_id, review_date, rating, feedback, reviewer_id) VALUES (1, '2023-12-01', 5, 'Excellent performance', 2);
ALTER TABLE employee_records ADD COLUMN middle_name TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_metadata ADD COLUMN internal_notes TEXT;
ALTER TABLE company_departments ADD COLUMN manager_name TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT;
ALTER TABLE employee_records ADD COLUMN office_phone TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_performance ADD COLUMN training_completed BOOLEAN;
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN project_lead_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip TEXT;
ALTER TABLE employee_records ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_metadata ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE employee_performance ADD COLUMN performance_goals TEXT;
ALTER TABLE company_departments ADD COLUMN extension_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE employee_records ADD COLUMN personal_email TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_metadata ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employee_performance ADD COLUMN salary_adjustment NUMERIC(10,2);
ALTER TABLE company_departments ADD COLUMN building_code TEXT;
ALTER TABLE audit_logs ADD COLUMN event_type TEXT;
ALTER TABLE employee_records ADD COLUMN social_security_last4 INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN project_scope TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE employee_records ADD COLUMN job_title TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN contract_number TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE company_departments ADD COLUMN capacity INTEGER;
ALTER TABLE audit_logs ADD COLUMN target_record_id INTEGER;
ALTER TABLE employee_records ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_phase TEXT;
ALTER TABLE project_metadata ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(10,2);
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employee_records ADD COLUMN nationality TEXT;
ALTER TABLE project_assignments ADD COLUMN task_list_url TEXT;
ALTER TABLE project_metadata ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE company_departments ADD COLUMN support_ticket_email TEXT;
ALTER TABLE audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE employee_records ADD COLUMN language_skills TEXT;
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_metadata ADD COLUMN legal_doc_reference TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_review_comment TEXT;
ALTER TABLE company_departments ADD COLUMN access_code TEXT;
ALTER TABLE audit_logs ADD COLUMN status_flag TEXT;
ALTER TABLE employee_records ADD COLUMN blood_type TEXT;
ALTER TABLE project_assignments ADD COLUMN hardware_assigned TEXT;
ALTER TABLE project_metadata ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE employee_performance ADD COLUMN mentoring_hours INTEGER;
ALTER TABLE company_departments ADD COLUMN external_site_url TEXT;
ALTER TABLE audit_logs ADD COLUMN client_browser TEXT;
ALTER TABLE employee_records ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_station_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN cloud_provider TEXT;
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE company_departments ADD COLUMN operating_hours TEXT;
ALTER TABLE audit_logs ADD COLUMN authentication_method TEXT;
ALTER TABLE employee_records ADD COLUMN vaccination_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN project_manager_name TEXT;
ALTER TABLE employee_performance ADD COLUMN manager_signature_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_departments ADD COLUMN department_alias TEXT;
ALTER TABLE audit_logs ADD COLUMN request_path TEXT;
ALTER TABLE employee_records ADD COLUMN preferred_pronouns TEXT;
ALTER TABLE project_assignments ADD COLUMN sprint_velocity INTEGER;
ALTER TABLE project_metadata ADD COLUMN deployment_frequency_per_week INTEGER;
ALTER TABLE employee_performance ADD COLUMN development_plan_status TEXT;
ALTER TABLE company_departments ADD COLUMN regional_headquarters TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent_string TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE project_assignments ADD COLUMN agile_methodology_type TEXT;
ALTER TABLE project_metadata ADD COLUMN test_coverage_percentage NUMERIC(5,2);
ALTER TABLE employee_performance ADD COLUMN career_path_alignment_score INTEGER;
ALTER TABLE company_departments ADD COLUMN timezone_offset TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE employee_records ADD COLUMN previous_employer_name TEXT;
ALTER TABLE project_assignments ADD COLUMN peer_feedback_required BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN jira_ticket_link TEXT;
ALTER TABLE employee_performance ADD COLUMN quarterly_bonus_eligible BOOLEAN;
ALTER TABLE company_departments ADD COLUMN vlan_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN system_message TEXT;
ALTER TABLE employee_records ADD COLUMN hobbies TEXT;
ALTER TABLE project_assignments ADD COLUMN git_repository_url TEXT;
ALTER TABLE project_metadata ADD COLUMN is_internal_tool BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN wellness_program_participation BOOLEAN;
ALTER TABLE company_departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN database_node_id INTEGER;
ALTER TABLE employee_records ADD COLUMN alumni_network_member BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_off_days_used INTEGER;
ALTER TABLE project_metadata ADD COLUMN slack_channel_url TEXT;
ALTER TABLE employee_performance ADD COLUMN skill_certification_earned TEXT;
ALTER TABLE company_departments ADD COLUMN is_shared_service BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN cluster_id TEXT;
ALTER TABLE employee_records ADD COLUMN salary_currency TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_metric_key TEXT;
ALTER TABLE project_metadata ADD COLUMN documentation_link TEXT;
ALTER TABLE employee_performance ADD COLUMN rating_adjustment_reason TEXT;
ALTER TABLE company_departments ADD COLUMN maintenance_window_day TEXT;
ALTER TABLE audit_logs ADD COLUMN app_version_id TEXT;