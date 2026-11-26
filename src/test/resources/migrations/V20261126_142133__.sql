DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 82000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date) VALUES (500, 1, 101, 'Setup DB', 'Configure primary instance', '2023-02-15');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (900, 500, 102, 'Looks good to proceed');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_security_badge_access BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(4, 2);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN testing_notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE departments ADD COLUMN service_level_agreement TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE task_comments ADD COLUMN resolution_time_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_a INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_b INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_feedback TEXT;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_impact_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN procurement_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN automated_deployment_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN cross_reference_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN internal_audit_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN cross_departmental_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(10);
ALTER TABLE projects ADD COLUMN strategic_alignment_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN priority_override_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN resource_requirements_json TEXT;
ALTER TABLE tasks ADD COLUMN validation_checksum VARCHAR(64);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id UUID;
ALTER TABLE task_comments ADD COLUMN reaction_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN tax_residency_country VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN benefit_eligibility_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number_hash VARCHAR(128);
ALTER TABLE employees ADD COLUMN social_security_id_hash VARCHAR(128);
ALTER TABLE employees ADD COLUMN next_of_kin_info TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN environmental_impact_report TEXT;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE tasks ADD COLUMN parent_epic_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN audit_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN read_by_list TEXT;
ALTER TABLE task_comments ADD COLUMN edited_by_user_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN delivery_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN termination_notice_period INTEGER;
ALTER TABLE project_assignments ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN reason_for_leaving TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligible_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN external_party_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_agreement_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE tasks ADD COLUMN source_event_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN error_log_trace TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE departments ADD COLUMN hierarchy_depth_level INTEGER;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN flagged_content_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN review_needed_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN approval_id VARCHAR(50)