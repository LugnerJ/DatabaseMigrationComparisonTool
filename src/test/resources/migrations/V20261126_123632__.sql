DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    priority INT,
    description TEXT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, TRUE);
INSERT INTO projects VALUES (1, 'Migration Alpha', 1, '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO project_members VALUES (1, 1, 101, 'Lead');
INSERT INTO project_tasks VALUES (1, 1, 'Setup DB', 101, '2023-02-01', 1, 'Initial setup of database schema.');

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_floor INT;
ALTER TABLE departments ADD COLUMN safety_officer_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN expected_revenue NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN secondary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN severity_score INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INT;
ALTER TABLE project_tasks ADD COLUMN deployment_date DATE;
ALTER TABLE project_members ADD COLUMN is_part_time BOOLEAN;
ALTER TABLE project_members ADD COLUMN allocation_percentage INT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_members ADD COLUMN specialized_skill_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certifications_held TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact_info TEXT;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN next_review_date DATE;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN career_path_track VARCHAR(100);
ALTER TABLE project_members ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN equipment_issued TEXT;
ALTER TABLE project_members ADD COLUMN software_access_levels TEXT;
ALTER TABLE project_members ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE project_members ADD COLUMN physical_key_access VARCHAR(50);
ALTER TABLE project_members ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE project_members ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE project_members ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_members ADD COLUMN allergies TEXT;
ALTER TABLE project_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_members ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN wellness_program_enrolled BOOLEAN;
ALTER TABLE project_members ADD COLUMN mental_health_support_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN sabbatical_days_accrued INT;
ALTER TABLE project_members ADD COLUMN vacation_days_accrued INT;
ALTER TABLE project_members ADD COLUMN sick_leave_days_accrued INT;
ALTER TABLE project_members ADD COLUMN unpaid_leave_days_taken INT;
ALTER TABLE project_members ADD COLUMN remote_work_agreement_signed BOOLEAN;
ALTER TABLE project_members ADD COLUMN ip_assignment_signed BOOLEAN;
ALTER TABLE project_members ADD COLUMN non_compete_signed BOOLEAN;
ALTER TABLE project_members ADD COLUMN nda_signed BOOLEAN;
ALTER TABLE project_members ADD COLUMN ethics_compliance_verified BOOLEAN;
ALTER TABLE project_members ADD COLUMN data_privacy_training_complete BOOLEAN;
ALTER TABLE project_members ADD COLUMN cybersecurity_certification_date DATE;
ALTER TABLE project_members ADD COLUMN last_login_ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN preferred_contact_method VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notification_preferences VARCHAR(255);
ALTER TABLE project_members ADD COLUMN internal_profile_visibility VARCHAR(20);
ALTER TABLE project_members ADD COLUMN mentoring_program_participation BOOLEAN;
ALTER TABLE project_members ADD COLUMN buddy_assigned_id INT;
ALTER TABLE project_members ADD COLUMN company_car_provided BOOLEAN;
ALTER TABLE project_members ADD COLUMN company_laptop_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN company_mobile_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN monitor_count INT;
ALTER TABLE project_members ADD COLUMN home_office_allowance_paid BOOLEAN;
ALTER TABLE project_members ADD COLUMN monthly_internet_stipend_amount NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN coffee_machine_access BOOLEAN;
ALTER TABLE project_members ADD COLUMN canteen_allowance_daily NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN parking_space_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN building_access_card_number VARCHAR(50)