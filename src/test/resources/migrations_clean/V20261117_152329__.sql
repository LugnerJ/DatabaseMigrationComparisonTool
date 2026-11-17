DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    date_of_birth DATE,
    employee_id VARCHAR(50) UNIQUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    department_id INT REFERENCES departments(id),
    owner_id INT REFERENCES users(id),
    total_budget NUMERIC(15, 2),
    notes TEXT,
    is_external BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(255),
    completion_percentage INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority INT
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Development team'), ('Human Resources', 'HR', 'People operations'), ('Sales', 'SLS', 'Revenue department');
INSERT INTO users (username, email, first_name, last_name, department_id, employee_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1, 'EMP001'), ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1, 'EMP002');
INSERT INTO projects (project_name, status, department_id, owner_id) VALUES ('Alpha', 'InProgress', 1, 1), ('Beta', 'Planning', 1, 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup DB', 'Completed', 10), (1, 'API Design', 'InProgress', 20), (2, 'Research', 'Pending', 5);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INT;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_mail_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE users ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Draft';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
INSERT INTO users (username, email, first_name, last_name, department_id, employee_id) VALUES ('mrodriguez', 'mrodriguez@example.com', 'Maria', 'Rodriguez', 2, 'EMP003');
UPDATE projects SET status = 'Completed' WHERE project_name = 'Alpha';
DELETE FROM project_tasks WHERE title = 'Research';
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_tasks ADD COLUMN attachments_path VARCHAR(500);
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN department_joined_date DATE;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INT;
ALTER TABLE projects ADD COLUMN owner_department_id INT;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE project_members ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preferences JSON;
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE departments ADD COLUMN vision_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_milestones INT;
ALTER TABLE project_members ADD COLUMN internal_rating INT;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN customer_id INT;
ALTER TABLE project_members ADD COLUMN skills_used TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_ids INT[];
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_tasks ADD COLUMN progress_log TEXT;
ALTER TABLE users ADD COLUMN salary_grade INT;
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE users ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN goal_description TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE users ADD COLUMN employment_contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joining_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN disciplinary_record TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN maintenance_period_months INT;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_address TEXT;
ALTER TABLE projects ADD COLUMN status_history JSON;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE users ADD COLUMN last_performance_review_score INT;
ALTER TABLE projects ADD COLUMN kpi_data JSON;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN certifications_list TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_attributes JSON;
ALTER TABLE users ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE departments ADD COLUMN department_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE users ADD COLUMN termination_reason TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INT;
ALTER TABLE users ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN issue_severity INT;
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_plan_doc_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_assignment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE users ADD COLUMN career_path_notes TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hourly_rate_internal NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE users ADD COLUMN educational_background TEXT;
ALTER TABLE projects ADD COLUMN engagement_model VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_cycle_id INT;
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_complexity_level INT;
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN requirement_id INT;
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN total_headcount INT;
ALTER TABLE project_tasks ADD COLUMN task_dependency_type VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_short_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN task_assignments_count INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason_code VARCHAR(10);
ALTER TABLE users ADD COLUMN work_location_id INT;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN organizational_level INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20)