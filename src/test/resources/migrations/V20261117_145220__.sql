DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    status VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    total_budget INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER,
    phase VARCHAR(50),
    client_name VARCHAR(255),
    is_internal BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags TEXT
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    allocation_percentage INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget, department_code) VALUES (1, 'Engineering', 'Building A', 500000, 'ENG');
INSERT INTO departments (dept_id, dept_name, location, budget, department_code) VALUES (2, 'Marketing', 'Building B', 250000, 'MKT');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000, 1, 'Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, total_budget, dept_id, priority_level, phase) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 1, 1, 'Planning');
INSERT INTO tasks (task_id, project_id, title, description, status, complexity_score, estimated_hours) VALUES (1001, 500, 'Setup Repo', 'Initialize git repository', 'Done', 1, 5);
INSERT INTO tasks (task_id, project_id, title, description, status, complexity_score, estimated_hours) VALUES (1002, 500, 'Database Schema', 'Design tables', 'In Progress', 5, 20);
INSERT INTO tasks (task_id, project_id, title, description, status, complexity_score, estimated_hours) VALUES (1003, 500, 'CI/CD Pipeline', 'Setup Jenkins', 'To Do', 8, 40);
INSERT INTO tasks (task_id, project_id, title, description, status, complexity_score, estimated_hours) VALUES (1004, 500, 'API Specs', 'Swagger documentation', 'To Do', 3, 15);
INSERT INTO tasks (task_id, project_id, title, description, status, complexity_score, estimated_hours) VALUES (1005, 500, 'Frontend Shell', 'React boilerplate', 'To Do', 4, 25);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, allocation_percentage) VALUES (1, 500, 101, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, allocation_percentage) VALUES (2, 500, 102, 'Support', 50);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Finished initialization');
ALTER TABLE departments ADD COLUMN internal_id SERIAL;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN read_by_author BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE employees ADD COLUMN proficiency_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_sector VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN sales_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_mime_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_country VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN automated_testing_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN manager_feedback TEXT;
ALTER TABLE employees ADD COLUMN internal_slack_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN emoji_reaction VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN access_level_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN overtime_hours_approved INTEGER;
ALTER TABLE employees ADD COLUMN team_lead_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_utilization_score INTEGER;
ALTER TABLE employees ADD COLUMN previous_experience_years INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mentions_user_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_scheme_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN project_sponsor_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted_by_user BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_rate_hourly NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN expected_completion_date DATE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE departments ADD COLUMN management_style VARCHAR(50);
ALTER TABLE projects ADD COLUMN board_meeting_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN ticket_number_external VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN comment_priority VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN yearly_goal_description TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_anniversary_date DATE;
ALTER TABLE departments ADD COLUMN site_manager_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_gates_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contractor_id INTEGER;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN peak_hours_start TIME;
ALTER TABLE projects ADD COLUMN governance_policy_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE task_comments ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN customer_satisfaction_score NUMERIC(4, 2);
ALTER TABLE tasks ADD COLUMN deployment_group_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN content_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN authorization_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_status_code VARCHAR(20)