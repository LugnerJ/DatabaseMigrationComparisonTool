DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS junior_dev;
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    manager_emp_id INTEGER REFERENCES employees(emp_id),
    is_contractor BOOLEAN DEFAULT FALSE,
    office_floor SMALLINT,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    is_internal BOOLEAN DEFAULT TRUE,
    confidentiality_level SMALLINT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage SMALLINT DEFAULT 0,
    severity_rank INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    created_by VARCHAR(50),
    updated_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT, UPDATE (completion_percentage) ON tasks TO employee_role;
GRANT SELECT, INSERT ON task_comments TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON tasks TO junior_dev;
INSERT INTO departments (dept_id, dept_name, location, budget, description) VALUES (1, 'Engineering', 'Building A', 500000.00, 'Core software development team');
INSERT INTO departments (dept_id, dept_name, location, budget, description) VALUES (2, 'HR', 'Building B', 100000.00, 'Human resources and recruitment');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000, 1, 'Developer');
INSERT INTO projects (project_id, project_name, status, priority, owner_id) VALUES (5001, 'Cloud Migration', 'Active', 1, 101);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, severity_rank) VALUES (9001, 5001, 'Setup VPC', 102, 1);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 9001, 102, 'Started working on VPC configuration.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (1, 5001, 102, 'Lead Backend Engineer', 100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN estimated_man_days INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN classification_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN office_floor SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN is_public SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN agile_methodology_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE task_comments ADD COLUMN is_thread_starter BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_reviewed_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN steering_committee_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE employees ADD COLUMN active_directory_dn TEXT;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE tasks ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN exit_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN regression_suite_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_category VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_privacy_rating INTEGER;
ALTER TABLE departments ADD COLUMN access_control_zone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_critical_path BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN software_stack_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN build_environment VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_automated_system_msg BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN task_authorization_level INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE departments ADD COLUMN primary_contact_emp_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE tasks ADD COLUMN testing_framework_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN sustainability_goals_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE tasks ADD COLUMN unit_test_coverage_percent INTEGER;
ALTER TABLE employees ADD COLUMN social_security_id_hash VARCHAR(64);
ALTER TABLE projects ADD COLUMN maintenance_window_requirement VARCHAR(100);
ALTER TABLE tasks ADD COLUMN logs_retention_days INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE employees ADD COLUMN commute_distance_km INTEGER;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN external_facing_website VARCHAR(255);
ALTER TABLE tasks ADD COLUMN hardware_resource_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE projects ADD COLUMN strategic_importance_index INTEGER;
ALTER TABLE tasks ADD COLUMN automated_deployment_pipeline_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN shadow_reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN contingency_fund_amount NUMERIC(12,2)