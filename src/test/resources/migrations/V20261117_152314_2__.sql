DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    salary_grade INT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employee_profiles(employee_id),
    department_id INT REFERENCES departments(department_id),
    project_status VARCHAR(50),
    estimated_cost NUMERIC(15, 2)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employee_profiles(employee_id),
    priority_level INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INT DEFAULT 0
);
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employee_profiles TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Berlin', 150000.00);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 5);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 2, 4);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-06-10', 1, 3);
INSERT INTO projects (project_name, start_date, end_date, manager_id, department_id, project_status, estimated_cost) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress', 100000.00);
INSERT INTO projects (project_name, start_date, end_date, manager_id, department_id, project_status, estimated_cost) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 2, 2, 'Planning', 50000.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority_level, due_date, is_completed, completion_percentage) VALUES (1, 'Setup AWS environment', 1, 1, '2023-02-01 09:00:00', TRUE, 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority_level, due_date, is_completed, completion_percentage) VALUES (1, 'Migrate databases', 3, 2, '2023-05-01 17:00:00', FALSE, 25);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority_level, due_date, is_completed, completion_percentage) VALUES (2, 'Design new logo', 2, 1, '2023-07-01 12:00:00', FALSE, 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority_level, due_date, is_completed, completion_percentage) VALUES (2, 'Update social media', 2, 3, '2023-08-01 12:00:00', FALSE, 0);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INT DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN priority_weight INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN is_internal_project BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employee_profiles(employee_id);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN access_level INT DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN skills TEXT[];
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employee_profiles(employee_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN client_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE employee_profiles ADD COLUMN probation_end_date DATE;
ALTER TABLE employee_profiles ADD COLUMN current_manager_id INT REFERENCES employee_profiles(employee_id);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_result VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_level INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN creation_reason TEXT;
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN GitHub_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN current_milestone INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN hardware_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE employee_profiles ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN customer_contact_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN security_policy_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN license_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN cancellation_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN contingency_id INT;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN work_shift_start TIME;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN story_points INT;
ALTER TABLE departments ADD COLUMN is_audit_compliant BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN last_compliance_check DATE;
ALTER TABLE employee_profiles ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN dependency_project_id INT REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employee_profiles ADD COLUMN office_access_card VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN badge_issue_date DATE;
ALTER TABLE projects ADD COLUMN executive_sponsor_id INT REFERENCES employee_profiles(employee_id);
ALTER TABLE projects ADD COLUMN strategic_goal_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolved_by INT REFERENCES employee_profiles(employee_id);
ALTER TABLE departments ADD COLUMN floor_access_zones TEXT[];
ALTER TABLE departments ADD COLUMN parking_spot_allocation INT;
ALTER TABLE employee_profiles ADD COLUMN emergency_exit_number VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN safety_training_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN printer_ip_range VARCHAR(50);
ALTER TABLE departments ADD COLUMN vlan_id INT;
ALTER TABLE employee_profiles ADD COLUMN vpn_access_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN requires_manager_approval BOOLEAN DEFAULT FALSE;