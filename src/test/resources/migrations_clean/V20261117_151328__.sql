DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_user_a;
DROP USER IF EXISTS migration_user_b;

CREATE USER migration_user_a WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_b WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    position_title VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50),
    budget_allocated INTEGER,
    description TEXT,
    owner_id INTEGER REFERENCES employees(emp_id),
    internal_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON task_comments TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_user_a;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_user_b;

INSERT INTO departments (dept_id, name, budget, manager_name) VALUES (1, 'Engineering', 500000, 'Alice');
INSERT INTO departments (dept_id, name, budget, manager_name) VALUES (2, 'Sales', 250000, 'Bob');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, office_location) VALUES (101, 1, 'John', 'Doe', 'john@example.com', 90000, '2020-01-15', 'New York');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, office_location) VALUES (102, 1, 'Jane', 'Smith', 'jane@example.com', 95000, '2019-03-22', 'London');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, office_location) VALUES (103, 2, 'Mike', 'Brown', 'mike@example.com', 70000, '2021-06-10', 'Tokyo');

INSERT INTO projects (project_id, name, start_date, deadline, priority, status, budget_allocated, owner_id) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress', 50000, 101);
INSERT INTO projects (project_id, name, start_date, deadline, priority, status, budget_allocated, owner_id) VALUES (2, 'Beta', '2023-02-01', '2023-11-30', 2, 'Planning', 30000, 102);

INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, actual_hours, assigned_to, due_date, complexity_level) VALUES (1, 1, 'Database Design', 40, 35, 101, '2023-03-01', 5);
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, actual_hours, assigned_to, due_date, complexity_level) VALUES (2, 1, 'API Development', 80, 0, 102, '2023-05-01', 8);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (1, 1, 101, 'Design is almost finalized');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (2, 2, 102, 'Still gathering requirements');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date, is_lead) VALUES (1, 1, 101, 'Backend Dev', '2023-01-02', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date, is_lead) VALUES (2, 1, 102, 'Frontend Dev', '2023-01-02', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date, is_lead) VALUES (3, 2, 103, 'Sales Lead', '2023-02-10', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN total_risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachments_present BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tech_stack_tags VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE departments ADD COLUMN office_building_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN audio_file_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_tax_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_specific_role_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_contractor_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN response_time_seconds INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_sprint_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE employees ADD COLUMN employee_status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN qms_compliance_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_status_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN auto_generated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mailing_address_line1 VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN job_grade_level VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_mitigation_plan_text TEXT;
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(255);
ALTER TABLE departments ADD COLUMN city_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_verification_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_level_id INTEGER;
ALTER TABLE departments ADD COLUMN state_province_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN infrastructure_provider_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN comment_priority_weight INTEGER;
ALTER TABLE departments ADD COLUMN country_code VARCHAR(2);
ALTER TABLE project_assignments ADD COLUMN project_sub_team_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_gender_code VARCHAR(1);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_order_number INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE departments ADD COLUMN zip_postal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_group_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN notification_sent_flag BOOLEAN DEFAULT FALSE