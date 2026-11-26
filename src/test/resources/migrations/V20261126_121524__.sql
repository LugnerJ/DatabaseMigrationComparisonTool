DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS employee_profiles;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    bio TEXT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    social_security_number_mask VARCHAR(20),
    last_login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    profile_id INT UNIQUE REFERENCES employee_profiles(profile_id),
    rank_level INT DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_employee_id INT REFERENCES employees(employee_id),
    budget_allocated NUMERIC(15, 2),
    office_location VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(dept_id),
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority_level INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INT DEFAULT 0
);

CREATE TABLE project_assignments (
    record_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated INT,
    task_notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN parent_project_id INT REFERENCES projects(project_id);
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_employee_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN assignee_role_requirement VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN job_title_formal VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(18, 2);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN created_by_employee_id INT REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN status_update_date DATE;
ALTER TABLE employee_profiles ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN salary_grade_step INT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE project_members ADD COLUMN participation_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approved_by_id INT REFERENCES employees(employee_id);
ALTER TABLE employee_profiles ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_external BOOLEAN;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN entry_date DATE;
ALTER TABLE project_tasks ADD COLUMN target_milestone VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN task_complexity_score INT;
ALTER TABLE employee_profiles ADD COLUMN license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level_index INT;
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_text TEXT;
ALTER TABLE employee_profiles ADD COLUMN performance_rating_history TEXT;
ALTER TABLE employees ADD COLUMN residence_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_url TEXT;
ALTER TABLE project_members ADD COLUMN comment_field TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_control_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE employee_profiles ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_assistant_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tech_stack_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged_total INT;
ALTER TABLE employee_profiles ADD COLUMN disciplinary_record_count INT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assigned_department_id INT REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN medical_note_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN temporary_access_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_subtask BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN native_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INT REFERENCES employees(employee_id);
ALTER TABLE project_members ADD COLUMN resource_level INT;
ALTER TABLE project_tasks ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN task_completion_date TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN work_from_home_days INT;
ALTER TABLE employees ADD COLUMN secondary_phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN secondary_cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_description TEXT;
ALTER TABLE project_members ADD COLUMN contract_duration_months INT;
ALTER TABLE project_tasks ADD COLUMN task_location_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN local_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_goal_summary TEXT;
ALTER TABLE project_members ADD COLUMN access_revocation_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN required_skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN validation_stamp VARCHAR(50)