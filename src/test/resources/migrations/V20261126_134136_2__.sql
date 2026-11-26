DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INT,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    assignee_id INT REFERENCES employees(emp_id),
    description TEXT,
    hours_estimated INT,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 300000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@company.com', 80000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@company.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'abrown@company.com', 60000);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'active', 1);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Brand Refresh', '2023-02-01', 'planning', 2);
INSERT INTO tasks (proj_id, assignee_id, description, hours_estimated) VALUES (1, 1, 'Setup cloud infra', 40);
INSERT INTO tasks (proj_id, assignee_id, description, hours_estimated) VALUES (1, 2, 'Migrate database', 80);
INSERT INTO tasks (proj_id, assignee_id, description, hours_estimated) VALUES (2, 3, 'Create logos', 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Reviewing requirements');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Waiting for permissions');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 2, 'Database Admin');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (2, 3, 'Designer');
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Paris', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Tokyo', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Dublin', 200000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'Wilson', 'bwilson@company.com', 70000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Davis', 'cdavis@company.com', 55000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (5, 'Diana', 'Evans', 'devans@company.com', 65000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (6, 'Evan', 'Foster', 'efoster@company.com', 90000);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Security Audit', '2023-03-01', 'active', 3);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Staff Training', '2023-04-01', 'planned', 4);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Legal Review', '2023-05-01', 'planning', 1);
INSERT INTO tasks (proj_id, assignee_id, description, hours_estimated) VALUES (3, 4, 'Run scans', 50);
INSERT INTO tasks (proj_id, assignee_id, description, hours_estimated) VALUES (4, 5, 'Organize workshops', 30);
INSERT INTO tasks (proj_id, assignee_id, description, hours_estimated) VALUES (5, 6, 'Review contracts', 100);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Scans running...');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Agenda finalized');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 6, 'Pending signature');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_number INT;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE task_comments ADD COLUMN is_important BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE departments ADD COLUMN working_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE tasks ADD COLUMN quality_score INT;
ALTER TABLE task_comments ADD COLUMN visibility_flag INT;
ALTER TABLE project_assignments ADD COLUMN audit_trail_id INT;
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE departments ADD COLUMN team_size_cap INT;
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN skill_set_required TEXT;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE departments ADD COLUMN accounting_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_level INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN formatting_type VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN project_role_id INT;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE tasks ADD COLUMN blockers_found BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN source_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN manager_approval_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE task_comments ADD COLUMN emoji_set_id INT;
ALTER TABLE project_assignments ADD COLUMN project_phase_assigned VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_service INT;
ALTER TABLE departments ADD COLUMN color_label VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_score FLOAT;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_rate_hourly NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_subcontractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit_id INT;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN character_count INT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INT;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_type VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN work_location_type VARCHAR(20)