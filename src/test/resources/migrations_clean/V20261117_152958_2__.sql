DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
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
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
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
    allocated_hours INTEGER
);

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, 92000, 'Active');
INSERT INTO projects (project_name, start_date, priority_level, description) VALUES ('System Overhaul', '2023-01-01', 1, 'Main database migration');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Schema Design', 1, '2023-12-31 23:59:59');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial planning phase initiated');

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN hardware_required VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN software_dependencies VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE projects ADD COLUMN external_vendor_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number_partial VARCHAR(4);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_project_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set_tags TEXT;
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN resource_intensity VARCHAR(50);
ALTER TABLE departments ADD COLUMN policy_compliance_date DATE;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN innovation_index INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN project_leader_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN impact_analysis_summary TEXT;
ALTER TABLE tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN growth_projection_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE tasks ADD COLUMN test_case_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE departments ADD COLUMN supply_chain_manager VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN operational_cost_monthly NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN bug_tracking_link TEXT;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_access_level INTEGER;
ALTER TABLE projects ADD COLUMN data_backup_policy VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_setup_required BOOLEAN;
ALTER TABLE projects ADD COLUMN vendor_sla_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN power_consumption_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN client_signoff_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN intellectual_property_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_control_policy VARCHAR(255);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10)