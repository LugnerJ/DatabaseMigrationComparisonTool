DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_name VARCHAR(255),
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_attachments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON tasks TO developer_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'Configure the network infrastructure', 1, 20);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 'Migrate production data', 2, 40);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 2, 'Pending cloud access keys');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_date DATE;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_corporate BOOLEAN;
ALTER TABLE task_attachments ADD COLUMN file_size_kb INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(128);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE task_attachments ADD COLUMN creator_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN branch_office_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE task_attachments ADD COLUMN scan_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE departments ADD COLUMN profit_center VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE departments ADD COLUMN sub_department_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE task_attachments ADD COLUMN storage_bucket VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN kpi_goal_value NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN management_level_limit INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE task_attachments ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN issue_priority_matrix VARCHAR(5);
ALTER TABLE task_attachments ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE employees ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(18, 2);
ALTER TABLE departments ADD COLUMN primary_system_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN display_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_scope_doc_url TEXT;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN estimated_finish_date TIMESTAMP;
ALTER TABLE task_attachments ADD COLUMN auto_delete_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_organization_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_notes TEXT;
ALTER TABLE departments ADD COLUMN support_ticket_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN compression_algo VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_token_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_jurisdiction_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN client_visible BOOLEAN;
ALTER TABLE task_comments ADD COLUMN thread_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN quality_assurance_team_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_attachments ADD COLUMN encryption_key_id VARCHAR(100)