DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name TEXT,
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status TEXT DEFAULT 'pending'
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 80000);
INSERT INTO projects (title, description, manager_id, priority) VALUES ('Alpha', 'Core System Upgrade', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Database Migration', 2);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN budget_allocation INTEGER;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE employees ADD COLUMN language_preference TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN project_code TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone_number TEXT;
ALTER TABLE departments ADD COLUMN fax_number TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN email_alias TEXT;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_id TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN mail_stop_code TEXT;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN version_tag TEXT;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE departments ADD COLUMN time_zone TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE project_tasks ADD COLUMN environment_target TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE departments ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE projects ADD COLUMN access_key_identifier TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_state TEXT;
ALTER TABLE employees ADD COLUMN badge_id TEXT;
ALTER TABLE departments ADD COLUMN external_link TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_contract_type TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_frequency TEXT;
ALTER TABLE project_tasks ADD COLUMN task_category TEXT;
ALTER TABLE employees ADD COLUMN uniform_size TEXT;
ALTER TABLE departments ADD COLUMN service_level_agreement TEXT;
ALTER TABLE projects ADD COLUMN maintenance_status TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE departments ADD COLUMN printer_ip_address TEXT;
ALTER TABLE projects ADD COLUMN total_risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_issued_date DATE;
ALTER TABLE departments ADD COLUMN janitorial_zone TEXT;
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_color TEXT;
ALTER TABLE employees ADD COLUMN key_card_access_ids TEXT;
ALTER TABLE departments ADD COLUMN wifi_ssid TEXT;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE employees ADD COLUMN last_review_score INTEGER;
ALTER TABLE departments ADD COLUMN asset_tag_prefix TEXT;
ALTER TABLE projects ADD COLUMN legal_compliance_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE departments ADD COLUMN vpn_group_name TEXT;
ALTER TABLE projects ADD COLUMN pmo_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN network_vlan_id INTEGER;
ALTER TABLE projects ADD COLUMN migration_status TEXT;
ALTER TABLE project_tasks ADD COLUMN visibility_setting TEXT;