DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_guest;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_tier INTEGER DEFAULT 1,
    department_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority_level INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(30),
    assigned_user_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP,
    notes TEXT,
    verified BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users_system TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;

GRANT SELECT ON users_system TO app_guest;
GRANT SELECT ON projects TO app_guest;
GRANT SELECT ON project_members TO app_guest;
GRANT SELECT ON project_tasks TO app_guest;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS middle_name VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS employee_code VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS marital_status VARCHAR(20);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS primary_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS access_level INTEGER;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS software_requirements TEXT;

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_spent NUMERIC(8, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS work_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS tool_used VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS client_facing BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS travel_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS expense_id INTEGER;