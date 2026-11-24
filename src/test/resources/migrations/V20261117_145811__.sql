DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Human Resources', 'NYC-02', 150000.00);
INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Marketing', 'LON-01', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-15', 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2022-02-20', 4);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2023-03-10', 3);

INSERT INTO projects (project_name, start_date, end_date, status, priority_rank) VALUES ('Cloud Migration', '2024-01-01', '2024-06-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_rank) VALUES ('Legacy System Upgrade', '2024-02-01', '2024-12-01', 'Planned', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed) VALUES (1, 'Configure AWS VPC', 1, '2024-03-01', FALSE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed) VALUES (1, 'Migrate Database', 2, '2024-04-01', FALSE);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Needs further review on security groups', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Database dump ready for testing', 2);

INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 2, 'DBA');

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255) DEFAULT 'Internal';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'Public';
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE task_comments ADD COLUMN resolved_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE employees ADD COLUMN primary_emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_tasks ADD COLUMN task_summary VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN facilities_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN read_by_everyone BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN contract_expiry_date DATE;
ALTER TABLE projects ADD COLUMN compliance_reqs TEXT;
ALTER TABLE departments ADD COLUMN cost_allocation_percent NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_version VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_station_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN last_updated_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_permission_mask INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN branch_office_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN source_code_ref VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN mention_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE project_tasks ADD COLUMN resource_requirements_id INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN secondary_role_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_everyone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_type_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_notes_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_control_repo_url TEXT;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN auto_generated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN travel_budget_allocation NUMERIC(12, 2)