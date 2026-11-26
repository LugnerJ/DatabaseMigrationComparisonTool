DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary_rank INT,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT,
    task_title VARCHAR(255),
    task_description TEXT,
    estimated_hours INT,
    status_code VARCHAR(20),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT,
    emp_id INT,
    role_description VARCHAR(100),
    hours_allocated INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Marketing', 'LA', 250000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_rank) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 5);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_rank) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 3);

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);

INSERT INTO tasks (project_id, task_title, task_description, estimated_hours, status_code) VALUES (1, 'Setup DB', 'Initialize schema', 40, 'OPEN');
INSERT INTO tasks (project_id, task_title, task_description, estimated_hours, status_code) VALUES (1, 'Load Data', 'Migrate old data', 80, 'PENDING');

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Lead Developer', 120);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE project_assignments ADD COLUMN entry_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN address_line1 TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN assigned_to_emp_id INT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_emp_id INT;
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(15);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_assignments ADD COLUMN feedback_note TEXT;
ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN time_logged_total INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE tasks ADD COLUMN retest_required BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_director VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE tasks ADD COLUMN iteration_number INT;
ALTER TABLE departments ADD COLUMN facility_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(20);
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN status_changed_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN capacity_max INT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN q1_goal_achievement INT;
ALTER TABLE tasks ADD COLUMN legacy_task_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE tasks ADD COLUMN comment_count INT;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(5);
ALTER TABLE employees ADD COLUMN team_lead_id INT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN archivable_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN biometric_id_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE departments ADD COLUMN safety_clearance_req INT;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_quarter VARCHAR(5);
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_key_hex VARCHAR(64);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE departments ADD COLUMN public_access_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN notification_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN work_log_json_string TEXT;
ALTER TABLE project_assignments ADD COLUMN remote_access_token VARCHAR(64);
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE projects ADD COLUMN legacy_migration_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN owner_group_id INT;
ALTER TABLE departments ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE employees ADD COLUMN biometric_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_mode_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN escalation_path_id INT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_token VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_id_guid VARCHAR(50);
ALTER TABLE projects ADD COLUMN final_evaluation_note TEXT;
ALTER TABLE tasks ADD COLUMN sequence_index INT;
ALTER TABLE departments ADD COLUMN maintenance_cycle_days INT;
ALTER TABLE employees ADD COLUMN preferred_work_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_retention_period INT;
ALTER TABLE tasks ADD COLUMN final_signoff_user_id INT;
ALTER TABLE project_assignments ADD COLUMN allocation_efficiency_metric NUMERIC(5, 2);