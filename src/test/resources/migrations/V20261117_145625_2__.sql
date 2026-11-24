DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Design', 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 2);

INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'in-progress');
INSERT INTO projects (project_name, status) VALUES ('UI Overhaul', 'planning');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead Designer');

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Refactor Auth', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup CI/CD', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Design System Docs', 3, 3);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Headquarters';
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN roadmap_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN department_owner INTEGER REFERENCES departments(department_id);
ALTER TABLE project_tasks ADD COLUMN label_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN authorized_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_admin_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_key_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN expected_completion_date DATE;
ALTER TABLE project_members ADD COLUMN primary_team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN auto_archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE departments ADD COLUMN internet_speed_mbps INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_limit INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_report_ref VARCHAR(50);
ALTER TABLE project_members ADD COLUMN timesheet_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN ventilation_system_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN cloud_provider_account_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_token_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN last_renovation_year INTEGER;
ALTER TABLE employees ADD COLUMN library_card_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN guest_wifi_password VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill_set TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN custom_json_configuration TEXT;
ALTER TABLE project_members ADD COLUMN project_role_level INTEGER;
ALTER TABLE departments ADD COLUMN emergency_evacuation_plan_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN wiki_page_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN time_spent_so_far INTEGER;
ALTER TABLE project_members ADD COLUMN workload_optimization_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_camera_count INTEGER;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating_score INTEGER;
ALTER TABLE departments ADD COLUMN energy_efficiency_class VARCHAR(5);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN feature_flag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weighting_factor NUMERIC(5,2)