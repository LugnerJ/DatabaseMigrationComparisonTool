DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    affected_id INTEGER,
    performed_by TEXT,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO application_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO application_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO application_manager;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO application_manager;

GRANT SELECT ON TABLE departments TO read_only_analyst;
GRANT SELECT ON TABLE employees TO read_only_analyst;
GRANT SELECT ON TABLE projects TO read_only_analyst;
GRANT SELECT ON TABLE project_members TO read_only_analyst;
GRANT SELECT ON TABLE project_tasks TO read_only_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane@example.com', '2021-03-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@example.com', '2019-11-10', 70000, 2);

INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Brand Refresh', 'New logo and site', '2023-05-01', 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Schema Design', 3, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Data Migration', 3, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Design Concepts', 2, '2023-06-01');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number TEXT;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE audit_logs ADD COLUMN server_node_name TEXT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_members ADD COLUMN weekly_hours_allocation INTEGER;
ALTER TABLE project_members ADD COLUMN start_date_on_project DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN application_version TEXT;
ALTER TABLE audit_logs ADD COLUMN detail_summary TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by_user_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE audit_logs ADD COLUMN payload_summary TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_number TEXT;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_code TEXT;
ALTER TABLE audit_logs ADD COLUMN client_version TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code TEXT;
ALTER TABLE employees ADD COLUMN access_key_card_id TEXT;
ALTER TABLE employees ADD COLUMN locker_id TEXT;
ALTER TABLE projects ADD COLUMN currency_code TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_logic_type TEXT;
ALTER TABLE audit_logs ADD COLUMN feature_flag_status TEXT;
ALTER TABLE audit_logs ADD COLUMN correlation_id TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE projects ADD COLUMN business_unit_code TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE audit_logs ADD COLUMN log_severity_level TEXT;
ALTER TABLE audit_logs ADD COLUMN internal_request_path TEXT;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_id TEXT;
ALTER TABLE projects ADD COLUMN region_restriction_code TEXT;
ALTER TABLE projects ADD COLUMN market_segment TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_comment_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN cluster_id TEXT;
ALTER TABLE audit_logs ADD COLUMN node_id TEXT;
ALTER TABLE employees ADD COLUMN retirement_plan_id TEXT;
ALTER TABLE employees ADD COLUMN union_membership_id TEXT;
ALTER TABLE projects ADD COLUMN growth_indicator_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost_basis NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_cost_basis NUMERIC(10,2);
ALTER TABLE audit_logs ADD COLUMN database_name TEXT;
ALTER TABLE audit_logs ADD COLUMN schema_name TEXT;
ALTER TABLE employees ADD COLUMN office_location_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN social_impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN query_execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN database_role_used TEXT