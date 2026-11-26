DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(id),
    hire_date DATE,
    salary_level INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    title TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    priority INT
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    milestone_name VARCHAR(200),
    due_date DATE,
    status_flag CHAR(1)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    effort_hours INT,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INT REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description VARCHAR(100),
    assigned_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 102);
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000.00, 103);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_level) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 4);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_level) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 3);

INSERT INTO projects (project_code, title, start_date, manager_id, priority) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_code, title, start_date, manager_id, priority) VALUES ('PRJ-002', 'Web Redesign', '2023-06-01', 2, 2);

INSERT INTO tasks (project_id, description, assigned_to, effort_hours) VALUES (1, 'Database schema update', 1, 40);
INSERT INTO tasks (project_id, description, assigned_to, effort_hours) VALUES (1, 'Network firewall config', 2, 20);
INSERT INTO tasks (project_id, description, assigned_to, effort_hours) VALUES (2, 'CSS framework implementation', 2, 60);

INSERT INTO project_milestones (project_id, milestone_name, due_date, status_flag) VALUES (1, 'Initial Setup', '2023-02-01', 'C');
INSERT INTO project_milestones (project_id, milestone_name, due_date, status_flag) VALUES (1, 'Testing Phase', '2023-04-01', 'P');
INSERT INTO project_milestones (project_id, milestone_name, due_date, status_flag) VALUES (2, 'Wireframes', '2023-07-01', 'P');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started working on the migration script', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for network access', 2);

INSERT INTO project_assignments (employee_id, project_id, role_description, assigned_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, assigned_date) VALUES (2, 1, 'Network Engineer', '2023-01-05');
INSERT INTO project_assignments (employee_id, project_id, role_description, assigned_date) VALUES (2, 2, 'Frontend Dev', '2023-06-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE tasks ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building INT;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT DEFAULT 100;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_head_id INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN location_site VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN lead_owner_id INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_factor INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN audit_trail VARCHAR(1000);
ALTER TABLE project_milestones ADD COLUMN compliance_req BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_id INT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN stakeholder_info TEXT;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE employees ADD COLUMN full_time_equivalent BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE project_milestones ADD COLUMN dependency_id INT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INT DEFAULT 40;
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN milestone_group_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INT;
ALTER TABLE departments ADD COLUMN department_prefix VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_hashed VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_team_id INT;
ALTER TABLE tasks ADD COLUMN time_estimate_minutes INT;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN active_from DATE;
ALTER TABLE departments ADD COLUMN organization_structure_id INT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN phase_gate_check BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN target_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_size_bytes BIGINT;
ALTER TABLE project_assignments ADD COLUMN active_until DATE;
ALTER TABLE departments ADD COLUMN cost_allocation_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN location_id INT;
ALTER TABLE project_milestones ADD COLUMN owner_id INT;
ALTER TABLE task_comments ADD COLUMN moderation_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id INT;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE tasks ADD COLUMN label_tags TEXT;
ALTER TABLE project_milestones ADD COLUMN alert_threshold_days INT;
ALTER TABLE task_comments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_multiplier NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN geo_zone_id INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN progress_snapshot_data TEXT;
ALTER TABLE task_comments ADD COLUMN source_app VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_access_role VARCHAR(50);
ALTER TABLE departments ADD COLUMN local_currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_milestones ADD COLUMN event_trigger_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_id INT;
ALTER TABLE tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN weight_factor NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN board_view_column_id INT;
ALTER TABLE tasks ADD COLUMN kanban_index INT;
ALTER TABLE project_milestones ADD COLUMN automated_email_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN spam_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN utilization_rate_target NUMERIC(5, 2);