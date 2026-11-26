DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN software_stack TEXT;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE team_members ADD COLUMN joined_date DATE;
ALTER TABLE team_members ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE team_members ADD COLUMN project_count INTEGER;
ALTER TABLE team_members ADD COLUMN current_manager_id INTEGER;
ALTER TABLE team_members ADD COLUMN remote_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN service_level_agreement TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN code_review_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_status VARCHAR(20);
ALTER TABLE team_members ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE team_members ADD COLUMN soft_skills_score INTEGER;
ALTER TABLE team_members ADD COLUMN technical_skills_score INTEGER;
ALTER TABLE team_members ADD COLUMN language_proficiency VARCHAR(50);
ALTER TABLE team_members ADD COLUMN certifications_held TEXT;
ALTER TABLE task_comments ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER;
ALTER TABLE task_comments ADD COLUMN helpful_score INTEGER;
ALTER TABLE task_comments ADD COLUMN referenced_employee_id INTEGER;
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vehicle_access_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_load_weight INTEGER