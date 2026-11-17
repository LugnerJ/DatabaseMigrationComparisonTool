DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS service_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'London');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 92000, 1);
INSERT INTO projects (title, description, start_date, department_id) VALUES ('Cloud Migration', 'Moving infra to cloud', '2023-05-01', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (1, 1, 'Setup VPC', 1, '2023-06-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (1, 2, 'IAM Configuration', 2, '2023-06-15 17:00:00');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_admin;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_code UUID;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN github_repo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN is_remote_worker BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE employees ADD COLUMN active_project_count INTEGER;
ALTER TABLE projects ADD COLUMN peak_developer_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_so_far INTEGER;
ALTER TABLE departments ADD COLUMN primary_color_hex VARCHAR(7);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN theme_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dev_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN capacity_max INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record BOOLEAN;
ALTER TABLE projects ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE employees ADD COLUMN is_suspended BOOLEAN;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN current_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50)