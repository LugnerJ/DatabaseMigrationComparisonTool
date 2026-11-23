DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status TEXT DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN office_location TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN citizenship TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN primary_language TEXT;
ALTER TABLE employees ADD COLUMN secondary_language TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE employees ADD COLUMN stack_overflow_profile TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN preferred_seat_location TEXT;
ALTER TABLE employees ADD COLUMN laptop_serial_number TEXT;
ALTER TABLE employees ADD COLUMN security_badge_id TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN technical_stack TEXT;
ALTER TABLE employees ADD COLUMN preferred_editor TEXT;
ALTER TABLE employees ADD COLUMN commute_type TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status TEXT;
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN used_vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN remaining_vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN pension_plan_id TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_id TEXT;
ALTER TABLE employees ADD COLUMN tax_identification_number TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number TEXT;
ALTER TABLE employees ADD COLUMN bank_routing_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN visa_type TEXT;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN clearance_level TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer TEXT;
ALTER TABLE employees ADD COLUMN university_degree TEXT;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN thesis_topic TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN fitness_interest BOOLEAN;
ALTER TABLE employees ADD COLUMN gym_membership_id TEXT;
ALTER TABLE employees ADD COLUMN community_service_hours INTEGER;
ALTER TABLE employees ADD COLUMN award_names TEXT;
ALTER TABLE employees ADD COLUMN publication_titles TEXT;
ALTER TABLE employees ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE employees ADD COLUMN speaking_engagements_count INTEGER;
ALTER TABLE employees ADD COLUMN patent_ids TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_expiry DATE;
ALTER TABLE employees ADD COLUMN hardware_refresh_cycle INTEGER;
ALTER TABLE employees ADD COLUMN assigned_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN docking_station_id TEXT;
ALTER TABLE employees ADD COLUMN keyboard_model TEXT;
ALTER TABLE employees ADD COLUMN mouse_model TEXT;
ALTER TABLE employees ADD COLUMN office_furniture_tags TEXT;
ALTER TABLE employees ADD COLUMN ergonomic_chair_id TEXT;
ALTER TABLE employees ADD COLUMN standing_desk_status BOOLEAN;
ALTER TABLE employees ADD COLUMN access_card_id TEXT;
ALTER TABLE employees ADD COLUMN building_access_zones TEXT;
ALTER TABLE employees ADD COLUMN elevator_access_level TEXT;
ALTER TABLE employees ADD COLUMN internal_wiki_page_link TEXT;
ALTER TABLE employees ADD COLUMN personal_bio_text TEXT;
ALTER TABLE employees ADD COLUMN favorite_team_sports TEXT;
ALTER TABLE employees ADD COLUMN favorite_food TEXT;
ALTER TABLE employees ADD COLUMN pet_names TEXT;
ALTER TABLE employees ADD COLUMN personal_website TEXT;
ALTER TABLE employees ADD COLUMN blogging_platform TEXT;
ALTER TABLE employees ADD COLUMN twitter_handle TEXT;
ALTER TABLE employees ADD COLUMN discord_username TEXT;
ALTER TABLE employees ADD COLUMN slack_id TEXT;
ALTER TABLE employees ADD COLUMN zoom_account_id TEXT;
ALTER TABLE employees ADD COLUMN teams_account_id TEXT;
ALTER TABLE employees ADD COLUMN jira_username TEXT;
ALTER TABLE employees ADD COLUMN confluence_username TEXT;
ALTER TABLE employees ADD COLUMN trello_board_id TEXT;
ALTER TABLE employees ADD COLUMN github_organization_role TEXT;
ALTER TABLE employees ADD COLUMN gitlab_access_level TEXT;
ALTER TABLE employees ADD COLUMN docker_hub_username TEXT;
ALTER TABLE employees ADD COLUMN kubernetes_cluster_access TEXT;
ALTER TABLE employees ADD COLUMN aws_iam_role TEXT;
ALTER TABLE employees ADD COLUMN azure_tenant_id TEXT;
ALTER TABLE employees ADD COLUMN gcp_project_id TEXT;
ALTER TABLE employees ADD COLUMN internal_tools_access TEXT;
ALTER TABLE employees ADD COLUMN wifi_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_access_required BOOLEAN;
ALTER TABLE employees ADD COLUMN multi_factor_auth_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN password_last_reset_date DATE;
ALTER TABLE employees ADD COLUMN account_status TEXT;
ALTER TABLE employees ADD COLUMN last_login_ip TEXT;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_failure_count INTEGER;
ALTER TABLE employees ADD COLUMN ip_whitelist TEXT;