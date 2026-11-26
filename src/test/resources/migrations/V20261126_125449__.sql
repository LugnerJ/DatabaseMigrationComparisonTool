DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INT,
    job_title VARCHAR(100),
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated INT,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    commenter_id INT REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    is_lead BOOLEAN DEFAULT FALSE,
    active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS priority_level INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS meta_data TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS modified_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code INT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS security_clearance INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approved_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score REAL;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_override INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS workflow_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_office_id INT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS vendor_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS completion_percentage INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS remote_access BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency VARCHAR(10);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS owner_id INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hardware_assigned VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate REAL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS branch_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS website_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category_id INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reply_to_comment_id INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS badge_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_person VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS insurance_policy_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective_statement TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS flag_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS parking_space_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated REAL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS public_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS bio_text TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor REAL;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS author_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS key_card_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_approval_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS facility_id INT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sustainability_rating INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blockers_count INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS cubicle_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS web_portal_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sector_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS template_id INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS browser_agent TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS locker_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS payment_terms VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS iso_certification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS user_session_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS building_access_level INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS operating_hours VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_location_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS total_time_spent REAL;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS internal_note TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_from_home_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_owner_id INT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_department_id INT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS issue_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS source_tool_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS equipment_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS review_date DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legacy_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS effort_estimate_units VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS floor_access_level INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS priority_override INT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_date DATE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS entry_gate_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_reference_number VARCHAR(100)