DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment VARCHAR(100),
    assigned_on DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN yearly_bonus_target NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN manager_feedback_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE employees ADD COLUMN secondary_skillset TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN cafeteria_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE employees ADD COLUMN training_completed_count INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE employees ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN tax_file_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employees ADD COLUMN fleet_vehicle_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_keyboard_layout VARCHAR(50);
ALTER TABLE employees ADD COLUMN ergonomic_chair_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitors_count INTEGER;
ALTER TABLE employees ADD COLUMN docking_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN printer_access_groups TEXT;
ALTER TABLE employees ADD COLUMN network_permissions_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member_status BOOLEAN;
ALTER TABLE employees ADD COLUMN union_chapter_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN political_affiliations TEXT;
ALTER TABLE employees ADD COLUMN community_service_hours INTEGER;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN highest_degree_earned VARCHAR(255);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN gpa NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN language_proficiency_levels TEXT;
ALTER TABLE employees ADD COLUMN travel_willingness_percentage INTEGER;
ALTER TABLE employees ADD COLUMN visa_expiration_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN total_worked_hours_lifetime NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN remote_ip_range VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_account_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_account_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_user_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_account_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN confluence_space_access TEXT;
ALTER TABLE employees ADD COLUMN base_salary_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone_extension VARCHAR(20);
ALTER TABLE employees ADD COLUMN pager_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN next_review_due_date DATE;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10)