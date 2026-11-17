DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50),
    priority_level INT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    category VARCHAR(50),
    task_code VARCHAR(20)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);

INSERT INTO projects (project_name, start_date, manager_id, status, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, manager_id, status, priority_level) VALUES ('Brand Refresh', '2023-02-01', 2, 'Planning', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, task_code) VALUES (1, 'Setup environment', 1, '2023-06-01 17:00:00', 40, 'TASK-001');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, task_code) VALUES (1, 'Migrate databases', 2, '2023-07-01 17:00:00', 80, 'TASK-002');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, task_code) VALUES (2, 'Design new logo', 2, '2023-08-01 17:00:00', 20, 'TASK-003');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN base_salary INT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_assigned VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN interests TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_fluency TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN project_assignment_count INT;
ALTER TABLE employees ADD COLUMN training_hours_completed INT;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN archived BOOLEAN;
ALTER TABLE employees ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN updated_by_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN version_number INT;
ALTER TABLE employees ADD COLUMN flag_for_review BOOLEAN;
ALTER TABLE employees ADD COLUMN display_color VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN food_preferences TEXT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN primary_physician_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN retirement_fund_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN next_review_due_date DATE;
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN teams_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linked_in_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_access_key_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN work_from_home_days_per_week INT;
ALTER TABLE employees ADD COLUMN sabbatical_days_earned INT;
ALTER TABLE employees ADD COLUMN vacation_days_left INT;
ALTER TABLE employees ADD COLUMN sick_days_left INT;
ALTER TABLE employees ADD COLUMN maternity_paternity_leave_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN drug_test_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_benefit VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_plan_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_plan_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN current_project_count INT;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50)