DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code INTEGER,
    description TEXT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    role VARCHAR(50),
    is_full_time BOOLEAN,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    performance_score INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    status VARCHAR(50),
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    objective TEXT,
    notes TEXT,
    milestone_count INTEGER,
    is_internal BOOLEAN,
    region_code VARCHAR(10),
    category VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    complexity_level INTEGER,
    dependencies_ids INTEGER[],
    is_urgent BOOLEAN,
    verification_code VARCHAR(50),
    archived_date TIMESTAMP,
    completion_percentage INTEGER,
    created_by VARCHAR(100)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN,
    reaction_code VARCHAR(10),
    edit_count INTEGER DEFAULT 0,
    attachment_path VARCHAR(500),
    is_flagged BOOLEAN,
    thread_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN,
    work_location VARCHAR(100),
    access_level VARCHAR(50),
    reported_hours INTEGER,
    is_active BOOLEAN
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN last_edited_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN revenue_goal INTEGER;
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN device_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_date DATE;
ALTER TABLE task_comments ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50)