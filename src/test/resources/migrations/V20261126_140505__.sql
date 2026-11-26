DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    office_floor INTEGER,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    performance_score INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER,
    project_status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER,
    is_critical BOOLEAN,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE data_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employee_details TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT ALL PRIVILEGES ON departments TO data_manager_user;
GRANT ALL PRIVILEGES ON employee_details TO data_manager_user;
GRANT ALL PRIVILEGES ON projects TO data_manager_user;
GRANT ALL PRIVILEGES ON project_milestones TO data_manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO data_manager_user;

GRANT analyst_role TO data_manager_user;

INSERT INTO departments (dept_id, dept_name, location_city, office_floor, budget_allocation) VALUES (1, 'Engineering', 'Berlin', 2, 500000.00);
INSERT INTO departments (dept_id, dept_name, location_city, office_floor, budget_allocation) VALUES (2, 'Human Resources', 'Berlin', 1, 150000.00);
INSERT INTO departments (dept_id, dept_name, location_city, office_floor, budget_allocation) VALUES (3, 'Finance', 'Munich', 3, 300000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, salary_grade, dept_id, performance_score) VALUES (101, 'Hans', 'Müller', 'hans.mueller@corp.de', '2020-01-15', 5, 1, 95);
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, salary_grade, dept_id, performance_score) VALUES (102, 'Anna', 'Schmidt', 'anna.schmidt@corp.de', '2019-03-22', 4, 2, 88);
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, salary_grade, dept_id, performance_score) VALUES (103, 'Klaus', 'Weber', 'klaus.weber@corp.de', '2021-06-01', 6, 3, 92);

INSERT INTO projects (project_id, project_title, start_date, end_date, manager_id, department_id, priority_level, project_status) VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_title, start_date, end_date, manager_id, department_id, priority_level, project_status) VALUES (5002, 'Talent Management Upgrade', '2024-02-01', '2024-06-01', 102, 2, 2, 'Planning');

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, completion_percentage, is_critical, description) VALUES (9001, 5001, 'Phase 1 Setup', '2024-03-01', 100, TRUE, 'Infrastructure provision');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, completion_percentage, is_critical, description) VALUES (9002, 5001, 'Phase 2 Migration', '2024-09-01', 20, TRUE, 'Data transfer and integration');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, completion_percentage, is_critical, description) VALUES (9003, 5002, 'Requirements Gathering', '2024-03-15', 50, FALSE, 'Feedback loop with HR team');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (8001, 5001, 101, 'Lead Architect', 400, '2024-01-01', '2024-12-31');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (8002, 5002, 102, 'Project Lead', 200, '2024-02-01', '2024-06-01');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN emergency_contact_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN qualification_level VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN previous_employer VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN medical_notes TEXT;
ALTER TABLE employee_details ADD COLUMN union_member BOOLEAN;
ALTER TABLE employee_details ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN tax_class INTEGER;
ALTER TABLE employee_details ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN bank_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employee_details ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN ip_address_assigned VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employee_details ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employee_details ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_details ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN office_building_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN company_car_plate VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN meal_voucher_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN cafeteria_access_card_number VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN equipment_laptop_model VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN equipment_mobile_model VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN software_license_key VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employee_details ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_details ADD COLUMN library_access_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN archive_access_code VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN tax_id VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN children_count INTEGER;
ALTER TABLE employee_details ADD COLUMN next_of_kin_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN next_of_kin_relationship VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN next_of_kin_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN salary_payment_day INTEGER;
ALTER TABLE employee_details ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN project_bonus_multiplier NUMERIC(5, 2);
ALTER TABLE employee_details ADD COLUMN vacation_days_entitlement INTEGER;
ALTER TABLE employee_details ADD COLUMN vacation_days_used INTEGER;
ALTER TABLE employee_details ADD COLUMN overtime_hours_banked INTEGER;
ALTER TABLE employee_details ADD COLUMN company_event_attendance_count INTEGER;
ALTER TABLE employee_details ADD COLUMN project_participation_count INTEGER;
ALTER TABLE employee_details ADD COLUMN peer_review_score_average NUMERIC(5, 2);
ALTER TABLE employee_details ADD COLUMN mentorship_count INTEGER;
ALTER TABLE employee_details ADD COLUMN blog_post_count INTEGER;
ALTER TABLE employee_details ADD COLUMN patents_filed_count INTEGER;
ALTER TABLE employee_details ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE employee_details ADD COLUMN travel_allowance_limit NUMERIC(15, 2);
ALTER TABLE employee_details ADD COLUMN daily_lunch_allowance NUMERIC(10, 2);
ALTER TABLE employee_details ADD COLUMN home_office_allowance NUMERIC(15, 2);
ALTER TABLE employee_details ADD COLUMN internet_stipend_amount NUMERIC(10, 2);
ALTER TABLE employee_details ADD COLUMN mobile_phone_allowance NUMERIC(10, 2);
ALTER TABLE employee_details ADD COLUMN gym_membership_subsidized BOOLEAN;
ALTER TABLE employee_details ADD COLUMN fitness_tracker_id VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN yoga_class_eligibility BOOLEAN;
ALTER TABLE employee_details ADD COLUMN mental_health_days_used INTEGER;
ALTER TABLE employee_details ADD COLUMN career_path_label VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_details ADD COLUMN probation_end_date DATE;
ALTER TABLE employee_details ADD COLUMN tenure_award_date DATE;
ALTER TABLE employee_details ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN notice_period_months INTEGER;
ALTER TABLE employee_details ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employee_details ADD COLUMN award_count INTEGER;
ALTER TABLE employee_details ADD COLUMN promotion_history_count INTEGER;
ALTER TABLE employee_details ADD COLUMN last_salary_review_date DATE;
ALTER TABLE employee_details ADD COLUMN next_salary_review_date DATE;
ALTER TABLE employee_details ADD COLUMN performance_review_cycle_months INTEGER;
ALTER TABLE employee_details ADD COLUMN feedback_visibility_to_peer BOOLEAN;
ALTER TABLE employee_details ADD COLUMN display_photo_path VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN signature_path VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN public_profile_url VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN internal_wiki_page_url VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN zoom_user_id VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN skype_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN professional_bio TEXT;
ALTER TABLE employee_details ADD COLUMN technical_skills_list TEXT;
ALTER TABLE employee_details ADD COLUMN core_values_alignment_score INTEGER;
ALTER TABLE employee_details ADD COLUMN team_player_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN leadership_potential_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN technical_debt_contribution_score INTEGER;
ALTER TABLE employee_details ADD COLUMN innovation_score INTEGER;
ALTER TABLE employee_details ADD COLUMN external_network_strength_score INTEGER;
ALTER TABLE employee_details ADD COLUMN internal_network_strength_score INTEGER;
ALTER TABLE employee_details ADD COLUMN task_completion_rate_percentage INTEGER;
ALTER TABLE employee_details ADD COLUMN resource_management_efficiency_score INTEGER;
ALTER TABLE employee_details ADD COLUMN quality_of_work_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN reliability_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN attendance_reliability_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN work_life_balance_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_collaboration_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN conflict_resolution_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN public_speaking_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN writing_skills_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN strategic_thinking_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN emotional_intelligence_rating INTEGER