DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON tasks TO employee_role;
GRANT INSERT ON task_comments TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-06-10', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 4, '2023-01-20', 70000);

INSERT INTO projects (project_name, start_date, deadline, priority) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, deadline, priority) VALUES ('Beta', '2023-02-01', '2024-06-01', 2);
INSERT INTO projects (project_name, start_date, deadline, priority) VALUES ('Gamma', '2023-03-01', '2024-03-01', 3);

INSERT INTO tasks (project_id, title, description, status, assigned_to) VALUES (1, 'Setup DB', 'Initialize primary DB cluster', 'Completed', 1);
INSERT INTO tasks (project_id, title, description, status, assigned_to) VALUES (1, 'Migrate Data', 'Move legacy data to new schema', 'In Progress', 2);
INSERT INTO tasks (project_id, title, description, status, assigned_to) VALUES (2, 'UX Design', 'Create wireframes', 'Pending', 4);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Completed successfully', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for production access', 2);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Data Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 2, 'Design Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN national_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_details TEXT;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN last_review_score INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN access_key_card_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_location_coordinates VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_personal_meeting_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone_extension VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN pension_fund_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnic_background VARCHAR(100);
ALTER TABLE employees ADD COLUMN martial_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN primary_emergency_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN fitness_subscription_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN meal_plan_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN key_access_code VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_mailing_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE employees ADD COLUMN mentee_id INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN completed_modules_count INTEGER;
ALTER TABLE employees ADD COLUMN hardware_assignment_list TEXT;
ALTER TABLE employees ADD COLUMN software_access_permissions TEXT;
ALTER TABLE employees ADD COLUMN remote_access_vpn_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN daily_meal_stipend NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN project_budget_approval_limit NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN equity_shares_count INTEGER;
ALTER TABLE employees ADD COLUMN vesting_start_date DATE;
ALTER TABLE employees ADD COLUMN vesting_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN exit_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_expiry_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN api_key_hashed VARCHAR(255);
ALTER TABLE employees ADD COLUMN cloud_storage_quota_gb INTEGER;
ALTER TABLE employees ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE employees ADD COLUMN virtual_desktop_instance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_project_ids INTEGER[];
ALTER TABLE employees ADD COLUMN skill_tags TEXT[];
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT[];
ALTER TABLE employees ADD COLUMN certification_dates DATE[];
ALTER TABLE employees ADD COLUMN past_employer_ids INTEGER[];
ALTER TABLE employees ADD COLUMN awards_received TEXT[];
ALTER TABLE employees ADD COLUMN publication_titles TEXT[];