DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'OPEN'
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_user;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN login_ip VARCHAR(50);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN software_requirements TEXT;

ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_points INTEGER;
ALTER TABLE tasks ADD COLUMN actual_points INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN label_color VARCHAR(10);
ALTER TABLE tasks ADD COLUMN external_link TEXT;
ALTER TABLE tasks ADD COLUMN branch_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN pull_request_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN rework_count INTEGER;
ALTER TABLE tasks ADD COLUMN creation_reason TEXT;