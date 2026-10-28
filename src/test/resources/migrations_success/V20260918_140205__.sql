DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN current_project_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN sick_days_accrued INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN awards_received INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN total_projects_completed INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_expiry DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_media_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN linked_in_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN git_hub_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN biography TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN library_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN assigned_laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN assigned_phone_imei VARCHAR(100);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit INT;
ALTER TABLE employees ADD COLUMN travel_budget_limit INT;
ALTER TABLE employees ADD COLUMN training_budget_limit INT;
ALTER TABLE employees ADD COLUMN medical_insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(255);
ALTER TABLE employees ADD COLUMN retirement_plan_enrollment BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_contribution_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN remote_work_allowance INT;
ALTER TABLE employees ADD COLUMN home_office_stipend INT;
ALTER TABLE employees ADD COLUMN equipment_return_date DATE;
ALTER TABLE employees ADD COLUMN resignation_reason TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN rehirable_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN final_salary_payout INT;
ALTER TABLE employees ADD COLUMN severance_package_amount INT;
ALTER TABLE employees ADD COLUMN previous_employer_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set_primary VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set_secondary VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN gpa_at_graduation NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN active_directory_dn VARCHAR(255);
ALTER TABLE employees ADD COLUMN vpn_access_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN multi_factor_auth_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_security_training_date DATE;
ALTER TABLE employees ADD COLUMN ip_address_whitelisted VARCHAR(50);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN temporary_access_until TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN audit_notes TEXT;
ALTER TABLE employees ADD COLUMN data_classification_level INT DEFAULT 1;