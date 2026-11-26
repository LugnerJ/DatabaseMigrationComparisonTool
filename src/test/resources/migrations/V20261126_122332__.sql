DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_region VARCHAR(100),
    head_of_department VARCHAR(255)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER DEFAULT 0,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'employed',
    date_of_birth DATE,
    emergency_contact VARCHAR(255),
    social_security_hash TEXT,
    office_phone VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    external_client_name VARCHAR(255),
    is_internal BOOLEAN DEFAULT TRUE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER DEFAULT 0,
    tags TEXT[],
    review_status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_visible_to_client BOOLEAN DEFAULT FALSE,
    attachment_path TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_start_date DATE,
    assignment_end_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_user;
INSERT INTO departments (name, code, budget, location_region) VALUES ('Engineering', 'ENG', 500000.00, 'North');
INSERT INTO departments (name, code, budget, location_region) VALUES ('Sales', 'SLS', 200000.00, 'West');
INSERT INTO departments (name, code, budget, location_region) VALUES ('Human Resources', 'HR', 100000.00, 'Central');
INSERT INTO departments (name, code, budget, location_region) VALUES ('Marketing', 'MKT', 150000.00, 'East');
INSERT INTO departments (name, code, budget, location_region) VALUES ('Support', 'SPT', 80000.00, 'Global');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 72000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-07-19', 65000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Evan', 'Wright', 'evan@company.com', '2023-02-10', 58000, 4);
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Migration Alpha', 'Core system migration', '2023-01-01', 1, 'active');
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Customer Portal', 'Web UI update', '2023-06-01', 3, 'planned');
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Internal Wiki', 'Documentation overhaul', '2023-08-15', 2, 'active');
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Mobile App', 'New feature set', '2023-09-01', 1, 'planned');
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Security Audit', 'Review of infrastructure', '2023-10-10', 4, 'in-progress');
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, estimated_hours) VALUES (1, 'DB Setup', 'Initialize schemas', 1, '2023-02-01', 20);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, estimated_hours) VALUES (1, 'Table Creation', 'Create base tables', 2, '2023-02-15', 40);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, estimated_hours) VALUES (2, 'Frontend Design', 'Wireframes', 5, '2023-07-01', 60);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, estimated_hours) VALUES (3, 'Write Docs', 'Documentation for engineers', 4, '2023-09-01', 30);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, estimated_hours) VALUES (5, 'Log Review', 'Verify audit logs', 3, '2023-11-01', 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Facing challenges with indexes');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 5, 'Design is almost done');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Needs more technical details');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 3, 'Approving the audit logs');
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50) DEFAULT 'junior';
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50) DEFAULT 'todo';
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN architecture_document_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating_last_year NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN feature_flag_dependency VARCHAR(100);
ALTER TABLE departments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_per_week_allocated INTEGER;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN direct_report_to INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN last_activity TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN total_headcount_limit INTEGER;
ALTER TABLE project_assignments ADD COLUMN on_call_rotation BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_check_date DATE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN reference_link TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_subsidized BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN equipment_ids INTEGER[];
ALTER TABLE projects ADD COLUMN stakeholder_contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year_budget INTEGER;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN testing_phase_duration_days INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_pipeline_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reference_task_id INTEGER;
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN custom_json_data_payload TEXT;
ALTER TABLE departments ADD COLUMN logo_url TEXT;
ALTER TABLE project_assignments ADD COLUMN comments_on_assignment TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_reason_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_checksum VARCHAR(64);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE projects ADD COLUMN billing_client_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN archive_reason VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_level_required INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN label_id_list INTEGER[];
ALTER TABLE task_comments ADD COLUMN pinned_to_top BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_crm_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_environment_url TEXT;
ALTER TABLE departments ADD COLUMN access_card_id_prefix VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_company_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technical_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN developer_notes TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE employees ADD COLUMN biometric_data_present BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN validation_logic_code VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_feedback_comment TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN personal_web_url TEXT;
ALTER TABLE projects ADD COLUMN default_billing_rate NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN display_color_code VARCHAR(10)