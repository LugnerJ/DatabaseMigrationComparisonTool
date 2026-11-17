DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    department_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours REAL
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room_number INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN favorite_color TEXT;
ALTER TABLE employees ADD COLUMN previous_employer TEXT;
ALTER TABLE employees ADD COLUMN education_degree TEXT;
ALTER TABLE employees ADD COLUMN university_name TEXT;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN language_skill_count INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_messenger_id TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_id TEXT;
ALTER TABLE employees ADD COLUMN insurance_provider TEXT;
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoes_size REAL;

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_level TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN client_contact_email TEXT;
ALTER TABLE projects ADD COLUMN project_web_link TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN staging_server_ip TEXT;
ALTER TABLE projects ADD COLUMN production_server_ip TEXT;
ALTER TABLE projects ADD COLUMN continuous_integration_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN testing_framework_name TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN secondary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN database_engine_version TEXT;
ALTER TABLE projects ADD COLUMN load_balancer_config TEXT;
ALTER TABLE projects ADD COLUMN ssl_certificate_expiry_date DATE;

ALTER TABLE tasks ADD COLUMN task_sequence_number INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN category_tag TEXT;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE tasks ADD COLUMN required_skill_set TEXT;
ALTER TABLE tasks ADD COLUMN meeting_id_reference INTEGER;
ALTER TABLE tasks ADD COLUMN hardware_resource_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN client_approval_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN archive_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN session_log_reference TEXT;
ALTER TABLE tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE tasks ADD COLUMN automated_test_result BOOLEAN;
ALTER TABLE tasks ADD COLUMN bug_ticket_link TEXT;
ALTER TABLE tasks ADD COLUMN documentation_updated BOOLEAN;
ALTER TABLE tasks ADD COLUMN team_standup_notes TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN jira_id TEXT;