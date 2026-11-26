DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS junior_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50),
    complexity_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    joined_at DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON projects TO junior_analyst;
GRANT SELECT ON tasks TO junior_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN remote_work_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN bug_severity INTEGER;
ALTER TABLE tasks ADD COLUMN integration_test_link TEXT;

ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN headcount_limit INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;

ALTER TABLE task_assignments ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE task_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE task_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_overtime BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN shift_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN machine_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN tool_usage_report TEXT;
ALTER TABLE task_assignments ADD COLUMN travel_expenses_incurred NUMERIC(10, 2);
ALTER TABLE task_assignments ADD COLUMN approval_status VARCHAR(50);

ALTER TABLE project_members ADD COLUMN security_level INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_members ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vpn_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN appraisal_score INTEGER;