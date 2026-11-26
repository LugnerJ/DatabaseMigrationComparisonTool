DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    budget_allocation INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_name) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_name) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 80000, 'Developer');
INSERT INTO projects (project_name, start_date, manager_id, priority_level, budget_allocation) VALUES ('Alpha Core', '2023-01-01', 1, 1, 100000);
INSERT INTO tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Database Schema Design', 'In Progress', 2, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial design looks promising.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Backend Engineer');

INSERT INTO employees (first_name, last_name, email, department_id, salary, role_name) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000, 'HR Assistant');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_name) VALUES ('Diana', 'Prince', 'diana@company.com', 1, 120000, 'Lead Architect');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_name) VALUES ('Evan', 'Wright', 'evan@company.com', 1, 75000, 'Junior Dev');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE tasks ADD COLUMN priority_value VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN last_reviewed_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN org_unit_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE tasks ADD COLUMN visibility_flag VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automation_level INTEGER;
ALTER TABLE projects ADD COLUMN launch_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN board_access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_token VARCHAR(64);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_frequency_requirement INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE projects ADD COLUMN legal_hold BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE tasks ADD COLUMN hardware_requirement VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN retirement_contribution_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN platform_target VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE tasks ADD COLUMN incident_priority INTEGER;
ALTER TABLE projects ADD COLUMN sandbox_env_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN data_retention_period_days INTEGER;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN patch_version VARCHAR(10);
ALTER TABLE projects ADD COLUMN incident_response_plan_url TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE tasks ADD COLUMN hotfix_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN disaster_recovery_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_filename VARCHAR(255);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_memory_usage_mb INTEGER;
ALTER TABLE projects ADD COLUMN internal_stakeholder_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_access_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN service_level_agreement_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN cache_invalidation_strategy VARCHAR(50);
ALTER TABLE projects ADD COLUMN traffic_load_expected INTEGER;
ALTER TABLE employees ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE tasks ADD COLUMN error_handling_protocol VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_sharing_policy VARCHAR(255)