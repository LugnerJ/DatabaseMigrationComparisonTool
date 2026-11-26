DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS report_viewer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer_user;

INSERT INTO departments (dept_name, budget, location_code) VALUES ('Engineering', 5000000.00, 'NYC-01');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Marketing', 2000000.00, 'LA-02');
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000.00);
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'Active');
INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup Database', 1, 1);
INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Refactor API', 2, 2);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial phase started');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Waiting for credentials');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Reviewing documentation');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Alpha Release', '2023-06-30');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 2, 'Backend Developer');
INSERT INTO employee_profiles (employee_id, bio, skills) VALUES (1, 'Expert in PostgreSQL', ARRAY['SQL', 'Java', 'Python']);
INSERT INTO employee_profiles (employee_id, bio, skills) VALUES (2, 'UI/UX Specialist', ARRAY['React', 'CSS', 'Figma']);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10,2);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN department_access_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN actual_hours SET DEFAULT 0.00;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN role_title SET DEFAULT 'Contributor';
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN employee_id TO staff_id;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO surname;
ALTER TABLE employee_profiles RENAME COLUMN employee_id TO staff_id;
ALTER TABLE project_assignments RENAME COLUMN employee_id TO staff_id;
ALTER TABLE tasks RENAME COLUMN assigned_to TO staff_id;
ALTER TABLE staff_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE staff_members ADD COLUMN home_address TEXT;
ALTER TABLE staff_members ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE staff_members ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE staff_members ADD COLUMN retirement_contribution NUMERIC(5,2);
ALTER TABLE staff_members ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN;
ALTER TABLE projects ADD COLUMN review_interval_days INTEGER;
ALTER TABLE projects ADD COLUMN jira_integration_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN dev_ops_pipeline_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN logs_path TEXT;
ALTER TABLE tasks ADD COLUMN cache_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN notification_sent BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN source_ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN system_message BOOLEAN;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE project_milestones ADD COLUMN build_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN testing_phase_passed BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_milestones ADD COLUMN approver_staff_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN release_note_content TEXT;
ALTER TABLE project_milestones ADD COLUMN rollback_plan_available BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN resource_requirements TEXT;