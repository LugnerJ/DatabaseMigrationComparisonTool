DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    region_code INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(id),
    priority INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    author_id INT REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_assigned VARCHAR(100),
    joined_date DATE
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
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN assigned_by_manager_id INT;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE tasks ADD COLUMN last_modified_by INT;
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN head_office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE tasks ADD COLUMN task_template_id INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE tasks ADD COLUMN priority_score INT;
ALTER TABLE project_assignments ADD COLUMN clearance_level INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE departments ADD COLUMN union_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type_id INT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN exit_interview_date DATE;
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN language_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category_id INT;
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE task_comments ADD COLUMN original_content TEXT;
ALTER TABLE projects ADD COLUMN access_group_id INT;
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_end_date DATE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN version_number INT;