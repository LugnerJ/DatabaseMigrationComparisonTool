DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-05-15');
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Alpha Platform', '2023-01-01', 'In Progress', 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to, status) VALUES (1, 'Database Schema', 'Design normalized tables', 1, 2, 'Pending');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, status) VALUES (1, 'API Documentation', 'Write Swagger files', 2, 2, 'In Progress');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Ensure primary keys are consistent.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Working on it.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_level_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN started_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN milestone_description TEXT;
ALTER TABLE project_milestones ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN revenue_stream VARCHAR(100);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sender_device_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_milestones ADD COLUMN stakeholder_notified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN summary_report_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_management_plan TEXT;
ALTER TABLE projects ADD COLUMN quality_standard_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN holiday_calendar_id INTEGER;
ALTER TABLE tasks ADD COLUMN reference_url TEXT;
ALTER TABLE tasks ADD COLUMN label_tags VARCHAR(100)[];
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE task_comments ADD COLUMN word_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN internal_review_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN external_review_status VARCHAR(50)