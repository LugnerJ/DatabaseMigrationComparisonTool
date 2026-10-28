DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    lead_id INT REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT ON employees TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;
GRANT SELECT, UPDATE(completed) ON project_tasks TO junior_dev_user;
GRANT SELECT, INSERT ON task_comments TO junior_dev_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2022-03-15', 75000, 'Junior Developer');

INSERT INTO projects (lead_id, name, start_date, status, description) 
VALUES (1, 'Cloud Migration', '2023-06-01', 'In Progress', 'Moving legacy systems to AWS.');

INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) 
VALUES (1, 2, 'Setup VPC', '2023-07-01', 40);

INSERT INTO task_comments (task_id, author_id, comment_body) 
VALUES (1, 1, 'Ensure security groups are locked down.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN primary_role_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN daily_standup_required BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INT;
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_alert BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_history_count INT;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INT;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN automated_tests_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number INT;
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE task_comments ADD COLUMN file_attachment_count INT;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN office_capacity INT;
ALTER TABLE employees ADD COLUMN keyboard_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_tracker_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_depth INT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN strategic_importance INT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN upvote_count INT;
ALTER TABLE project_assignments ADD COLUMN remote_hardware_returned BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_extension INT;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_velocity_points INT;
ALTER TABLE task_comments ADD COLUMN read_by_recipient BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE departments ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INT;
ALTER TABLE task_comments ADD COLUMN mentioned_user_id INT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_estimate_buffer FLOAT;
ALTER TABLE task_comments ADD COLUMN link_count INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE departments ADD COLUMN security_zone_level INT;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE task_comments ADD COLUMN system_generated_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN weekly_max_hours INT;
ALTER TABLE departments ADD COLUMN service_level_agreement_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_profile_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE task_comments ADD COLUMN last_modified_by_id INT;
ALTER TABLE project_assignments ADD COLUMN project_specific_notes TEXT;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_level_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_link VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN response_time_ms FLOAT;