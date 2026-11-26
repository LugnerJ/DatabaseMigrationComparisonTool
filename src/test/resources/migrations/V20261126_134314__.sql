DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(emp_id),
    priority INT DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    hours_allocated INT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments, employees, projects, tasks, task_comments, project_assignments TO app_admin;
GRANT SELECT ON TABLE departments, employees, projects, tasks, task_comments, project_assignments TO report_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, 70000);

INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 'in-progress');
INSERT INTO projects (title, description, start_date, status) VALUES ('Mobile App Redesign', 'Update UI/UX for iOS and Android', '2023-03-15', 'planned');
INSERT INTO projects (title, description, start_date, status) VALUES ('Quarterly Audit', 'Annual finance audit', '2023-06-01', 'planned');

INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Define Architecture', 1, 1);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Provision VPC', 2, 1);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (2, 'Design Mockups', 5, 2);

INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 2, 'Initial architecture looks solid.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Agreed, proceeding with VPC configuration.');

INSERT INTO project_assignments (project_id, emp_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 400);
INSERT INTO project_assignments (project_id, emp_id, role, hours_allocated) VALUES (1, 2, 'DevOps Engineer', 300);
INSERT INTO project_assignments (project_id, emp_id, role, hours_allocated) VALUES (2, 5, 'Designer', 150);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocked_by INT REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE departments ADD COLUMN head_of_dept INT REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE tasks ADD COLUMN dependency_graph_id INT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_stakeholder VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN roadmap_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE departments ADD COLUMN regional_hq BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN travel_allowance NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(1000);
ALTER TABLE departments ADD COLUMN inventory_managed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(1000);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE tasks ADD COLUMN issue_tracking_link VARCHAR(1000);
ALTER TABLE employees ADD COLUMN training_hours_completed INT;
ALTER TABLE projects ADD COLUMN contingency_plan_url VARCHAR(1000);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(500);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_vendor_id INT;
ALTER TABLE tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employee_status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE departments ADD COLUMN organizational_unit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_initiative_id INT;
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_level INT;
ALTER TABLE departments ADD COLUMN reporting_manager_id INT REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN governance_board_id INT;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vacation_balance_days NUMERIC(5, 1);
ALTER TABLE projects ADD COLUMN cross_functional_tag VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INT;
ALTER TABLE tasks ADD COLUMN execution_environment VARCHAR(100);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN time_spent_total INT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN archival_status_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_control_group_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN business_unit_id INT;
ALTER TABLE tasks ADD COLUMN last_modified_by INT REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN work_from_home_percentage INT;
ALTER TABLE projects ADD COLUMN project_scope_statement TEXT;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating INT;
ALTER TABLE employees ADD COLUMN work_visa_expiration_date DATE;
ALTER TABLE projects ADD COLUMN project_type_id INT;
ALTER TABLE tasks ADD COLUMN related_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN emergency_notification_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_notes TEXT;
ALTER TABLE employees ADD COLUMN user_timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_cycle VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE employees ADD COLUMN active_project_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN financial_category_id INT;
ALTER TABLE departments ADD COLUMN parent_organization_unit VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_id_hash VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_lifecycle_stage VARCHAR(50);
ALTER TABLE tasks ADD COLUMN critical_path_index INT;
ALTER TABLE employees ADD COLUMN employment_agreement_version VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_mitigation_strategy TEXT;
ALTER TABLE departments ADD COLUMN department_color_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_satisfaction_score INT;
ALTER TABLE tasks ADD COLUMN sequence_number INT;
ALTER TABLE employees ADD COLUMN total_experience_years INT;
ALTER TABLE projects ADD COLUMN project_visibility_flag VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_response_point_id INT REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN primary_skill_tag VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_completion_date DATE;
ALTER TABLE tasks ADD COLUMN data_migration_ref_id INT;
ALTER TABLE employees ADD COLUMN profile_picture_uri VARCHAR(1000);
ALTER TABLE projects ADD COLUMN client_industry_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_allocation_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_dependency_list TEXT;
ALTER TABLE tasks ADD COLUMN error_log_path VARCHAR(1000)