DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    priority_level INTEGER
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000, 'Boston');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, '2022-06-12', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Evan', 'Frank', 'evan@company.com', 4, '2023-01-10', 65000);

INSERT INTO projects (title, description, start_date, manager_id, status, priority) VALUES ('Alpha', 'Core infrastructure', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (title, description, start_date, manager_id, status, priority) VALUES ('Beta', 'Client portal', '2023-02-01', 2, 'Planning', 2);
INSERT INTO projects (title, description, start_date, manager_id, status, priority) VALUES ('Gamma', 'Market analysis', '2023-03-01', 4, 'Active', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Design DB', 1, '2023-12-01', 40, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Setup CI/CD', 2, '2023-12-15', 20, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Draft UI', 2, '2024-01-01', 60, 2);

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_members, project_tasks TO service_admin;
GRANT SELECT ON departments, employees, projects, project_members, project_tasks TO report_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN driving_license VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN major VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN language_fluency VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_access_level INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN stock_options_count INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN leave_balance_days INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN archival_status BOOLEAN;
ALTER TABLE employees ADD COLUMN access_logs TEXT;
ALTER TABLE employees ADD COLUMN ip_whitelist TEXT;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN password_last_reset TIMESTAMP;
ALTER TABLE employees ADD COLUMN primary_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_account_active BOOLEAN;
ALTER TABLE employees ADD COLUMN vdi_login_required BOOLEAN;
ALTER TABLE employees ADD COLUMN security_training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN incident_report_count INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_exists BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE employees ADD COLUMN physical_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN cafeteria_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN diet_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN relationship_to_contact VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_preferences TEXT;
ALTER TABLE employees ADD COLUMN seating_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE employees ADD COLUMN internal_project_notes TEXT;
ALTER TABLE employees ADD COLUMN performance_feedback_summary TEXT;
ALTER TABLE employees ADD COLUMN social_media_profile_url TEXT;
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE employees ADD COLUMN mentorship_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentee_count INTEGER;
ALTER TABLE employees ADD COLUMN mentor_assigned VARCHAR(255);
ALTER TABLE employees ADD COLUMN committee_memberships TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours INTEGER;
ALTER TABLE employees ADD COLUMN community_involvement_notes TEXT;
ALTER TABLE employees ADD COLUMN publications_list TEXT;
ALTER TABLE employees ADD COLUMN patents_owned TEXT;
ALTER TABLE employees ADD COLUMN special_accommodations TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_fit_score INTEGER;
ALTER TABLE employees ADD COLUMN leadership_potential_score INTEGER;
ALTER TABLE employees ADD COLUMN technical_debt_contribution_score INTEGER;
ALTER TABLE employees ADD COLUMN collaboration_score INTEGER;
ALTER TABLE employees ADD COLUMN communication_style VARCHAR(100);
ALTER TABLE employees ADD COLUMN learning_agility_score INTEGER;
ALTER TABLE employees ADD COLUMN stress_tolerance_score INTEGER;
ALTER TABLE employees ADD COLUMN conflict_resolution_score INTEGER;
ALTER TABLE employees ADD COLUMN adaptability_score INTEGER;
ALTER TABLE employees ADD COLUMN strategic_thinking_score INTEGER;
ALTER TABLE employees ADD COLUMN creativity_score INTEGER;
ALTER TABLE employees ADD COLUMN initiative_score INTEGER;
ALTER TABLE employees ADD COLUMN accountability_score INTEGER;
ALTER TABLE employees ADD COLUMN focus_area VARCHAR(255)