DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(500),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT, UPDATE ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2020-01-15');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (102, 2, 'Jane', 'Smith', 'jane.smith@corp.com', 75000.00, '2021-03-22');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 3, 'Active');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, is_completed, estimated_hours) VALUES (1, 1, 101, 'Setup Database', 'Configure Postgres instances', FALSE, 40.00);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 101, 'Initial setup completed.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE tasks ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE departments ADD COLUMN legacy_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archive BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_score FLOAT8;
ALTER TABLE projects ADD COLUMN risk_assessment_text TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_log_summary TEXT;
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating FLOAT8;
ALTER TABLE tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN story_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN quarterly_budget_allocation NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN delivery_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN validation_rules_json VARCHAR(2000);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN partner_company_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(255);
ALTER TABLE tasks ADD COLUMN ticket_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN blockers_list VARCHAR(1000);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(1000);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_id_card_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN financial_model_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_key_card_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN executive_sponsor_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_total NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN local_time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE tasks ADD COLUMN original_estimate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_sovereignty_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE employees ADD COLUMN last_performance_review_date DATE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(500);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN furniture_inventory_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN medical_clearance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(50)