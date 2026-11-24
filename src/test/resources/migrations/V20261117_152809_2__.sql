DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    priority_rank INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_type VARCHAR(50),
    hours_allocated INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (2, 'Marketing', 'LON-02', 250000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_level) VALUES (101, 1, 'Alice', 'Smith', 'asmith@corp.com', '2020-01-15', 95000, 5);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_level) VALUES (102, 1, 'Bob', 'Jones', 'bjones@corp.com', '2021-03-22', 88000, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status_code, priority_rank) VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, is_completed) VALUES (9001, 5001, 'Setup Database Cluster', 101, '2023-06-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, is_completed) VALUES (9002, 5001, 'Refactor API Endpoints', 102, '2023-12-01', FALSE);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (1, 9001, 'Cluster initialized successfully', 101);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_type, hours_allocated) VALUES (1, 5001, 101, 'Lead Architect', 160);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects RENAME COLUMN priority_rank TO project_priority;
ALTER TABLE employees RENAME COLUMN job_level TO seniority_level;
ALTER TABLE project_tasks RENAME COLUMN due_date TO target_completion_date;
ALTER TABLE departments RENAME COLUMN location_code TO region_identifier;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
INSERT INTO departments (department_id, department_name, region_identifier, budget_limit, internal_code) VALUES (3, 'HR', 'BER-03', 100000.00, 'HR001');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, seniority_level, active_status) VALUES (103, 3, 'Charlie', 'Brown', 'cbrown@corp.com', '2022-05-10', 70000, 3, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status_code, project_priority, client_name) VALUES (5002, 'Brand Refresh', '2023-09-01', '2024-03-01', 'PLANNING', 2, 'Global Corp');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, target_completion_date, is_completed, estimated_hours) VALUES (9003, 5002, 'Create moodboard', 103, '2023-10-01', FALSE, 20);
INSERT INTO task_comments (comment_id, task_id, body, author_id, visibility_level) VALUES (2, 9003, 'Looking for design feedback', 103, 2);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_type, hours_allocated) VALUES (2, 5002, 103, 'Project Coordinator', 80);
UPDATE employees SET salary = salary * 1.05 WHERE seniority_level > 3;
UPDATE project_tasks SET is_completed = TRUE WHERE target_completion_date < CURRENT_DATE;
UPDATE projects SET status_code = 'COMPLETED' WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget_limit = budget_limit * 1.1 WHERE region_identifier LIKE 'NYC%';
UPDATE task_comments SET visibility_level = 0 WHERE author_id = 101;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN category_tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN metadata_json TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN label_tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE departments ADD COLUMN iso_country_code CHAR(2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN contract_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN impact_factor INTEGER;
ALTER TABLE task_comments ADD COLUMN emoji_reaction VARCHAR(5);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mentions_list VARCHAR(500);
ALTER TABLE employees ADD COLUMN timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_zone_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN ticket_link VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN owner_department_id INTEGER;
ALTER TABLE departments ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN version_hash VARCHAR(64)