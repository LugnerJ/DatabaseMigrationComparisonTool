DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');

INSERT INTO employees (department_id, first_name, last_name, email, salary, role) 
VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) 
VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Junior Dev');

INSERT INTO projects (owner_id, title, description, status, priority) 
VALUES (1, 'Cloud Migration', 'Migrate on-prem infrastructure to cloud', 'In Progress', 1);

INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) 
VALUES (1, 2, 'Setup Terraform files', 20);

INSERT INTO task_comments (task_id, author_id, content) 
VALUES (1, 1, 'Make sure to use the new provider versions');

INSERT INTO project_assignments (project_id, employee_id, role_in_project) 
VALUES (1, 2, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN end_date_actual DATE;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN estimated_revenue INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN architecture_review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN sub_department_count INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_off_days INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE task_comments ADD COLUMN upvotes INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN emergency_exit_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN peer_review_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN kpi_target INTEGER;
ALTER TABLE departments ADD COLUMN audit_compliance_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE tasks ADD COLUMN legacy_support_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE tasks ADD COLUMN dependency_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN capacity_utilization INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN total_desk_capacity INTEGER;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE tasks ADD COLUMN time_logged_total INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN network_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN issue_template_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_to_top BOOLEAN;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN equipment_inventory_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_extension INTEGER;
ALTER TABLE tasks ADD COLUMN jira_ticket_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN cost_allocation_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE employees ADD COLUMN bio_summary TEXT;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN resolved_by_id INTEGER;
ALTER TABLE projects ADD COLUMN privacy_policy_version VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_on_duty_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN security_clearance_required VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_planned_hours INTEGER;
ALTER TABLE employees ADD COLUMN employment_contract_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_status BOOLEAN;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_status_change_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_tier INTEGER;
ALTER TABLE projects ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE employees ADD COLUMN is_internship BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN related_url_link VARCHAR(500)