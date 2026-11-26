DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'TODO',
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_by INTEGER REFERENCES employees(id),
    change_description TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22');
INSERT INTO projects (name, description, start_date, manager_id) VALUES ('Alpha', 'Core Infrastructure', '2023-01-01', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Setup CI/CD', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Ensure security is prioritised.');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_history ADD COLUMN change_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_head_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN revenue_goal NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_level_required INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN full_time BOOLEAN;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE task_history ADD COLUMN remote_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN profile_image_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN storage_bucket_path VARCHAR(1000);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE projects ADD COLUMN partner_org_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN architectural_impact_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_tags VARCHAR(1000);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN automated_testing_link VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN source_branch VARCHAR(255);
ALTER TABLE task_history ADD COLUMN user_agent_string VARCHAR(1000)