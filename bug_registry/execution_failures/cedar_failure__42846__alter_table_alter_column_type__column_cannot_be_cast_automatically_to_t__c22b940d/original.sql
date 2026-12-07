DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT,
    phone_number VARCHAR(50),
    email VARCHAR(255),
    office_code VARCHAR(10)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    is_manager BOOLEAN DEFAULT FALSE,
    date_of_birth DATE,
    years_of_experience INTEGER,
    access_level INTEGER,
    emergency_contact VARCHAR(255),
    social_security_number VARCHAR(20)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255),
    notes TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_remote BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50),
    internal_ref_number VARCHAR(100),
    audit_log TEXT,
    approval_status VARCHAR(50)
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO departments (name, budget, location, manager_id) VALUES ('Engineering', 500000.00, 'Building A', 1);
INSERT INTO departments (name, budget, location, manager_id) VALUES ('HR', 150000.00, 'Building B', 2);
INSERT INTO departments (name, budget, location, manager_id) VALUES ('Sales', 300000.00, 'Building C', 3);
INSERT INTO employees (first_name, last_name, department_id, hire_date, salary, job_title, email) VALUES ('John', 'Doe', 1, '2020-01-01', 80000, 'Dev', 'john@example.com');
INSERT INTO employees (first_name, last_name, department_id, hire_date, salary, job_title, email) VALUES ('Jane', 'Smith', 2, '2020-02-01', 60000, 'HR Mgr', 'jane@example.com');
INSERT INTO tasks (title, priority, status, assigned_to) VALUES ('Fix Login', 1, 'Open', 1);
INSERT INTO tasks (title, priority, status, assigned_to) VALUES ('Recruit Staff', 2, 'In Progress', 2);
INSERT INTO project_assignments (task_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_assignments (task_id, employee_id, role_description, allocation_percentage) VALUES (2, 2, 'HR Lead', 50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_skype_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_tasks_count INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN review_comments TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contractor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN deliverables_expected TEXT;
ALTER TABLE project_assignments ADD COLUMN penalty_clause_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE tasks ALTER COLUMN priority TYPE VARCHAR(20);
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage TYPE NUMERIC(5, 2);
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main HQ';
ALTER TABLE employees ALTER COLUMN is_manager SET DEFAULT false;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN is_remote SET DEFAULT true;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN legacy_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN revenue_goal NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(100);