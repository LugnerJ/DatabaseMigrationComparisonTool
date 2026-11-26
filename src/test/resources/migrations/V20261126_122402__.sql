DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2023-05-15', 75000);
INSERT INTO projects (project_name, start_date, deadline, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'active');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Database Refactor', 'Migrate schemas to Postgres 16', 5, 1, '2024-06-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started the migration process.');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN file_size_kb INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags_array VARCHAR(100)[];
ALTER TABLE task_attachments ADD COLUMN uploader_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE tasks ADD COLUMN deployment_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN storage_bucket_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN functional_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN archiving_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN encryption_algorithm VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_portal_link VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_sla_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN source_code_branch VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN working_hours_per_week INTEGER;
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN access_scope VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN category_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_weight NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN custom_json_data TEXT;
ALTER TABLE task_attachments ADD COLUMN public_access_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_due_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN automated_test_result VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN checksum_hash VARCHAR(64);
ALTER TABLE employees ADD COLUMN home_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN climate_control_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN branding_theme VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE task_attachments ADD COLUMN file_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN formatting_style VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN printer_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN milestone_dates_list TEXT;
ALTER TABLE tasks ADD COLUMN estimated_start_date TIMESTAMP;
ALTER TABLE task_attachments ADD COLUMN storage_path_alias VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN original_content_snapshot TEXT;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN related_jira_ticket VARCHAR(50)