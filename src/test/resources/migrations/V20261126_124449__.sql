DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO projects (project_name, priority) VALUES ('Migration Project', 1);
INSERT INTO projects (project_name, priority) VALUES ('UI Refresh', 2);
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (1, 'Database Schema', 100);
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (1, 'Data Import', 50);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 2, 'Designer');
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_01;
GRANT SELECT ON departments TO dev_user_02;
GRANT SELECT ON employees TO dev_user_02;
GRANT SELECT ON projects TO dev_user_02;
GRANT SELECT ON tasks TO dev_user_02;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_ext VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN entry_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN total_estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN is_centralized BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN grade_level INTEGER;
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_days_used INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN residential_zip VARCHAR(10);
ALTER TABLE tasks ADD COLUMN time_spent_minutes INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE project_assignments ADD COLUMN assignment_type_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN;
ALTER TABLE employees ADD COLUMN current_shift VARCHAR(20);
ALTER TABLE tasks ADD COLUMN auto_notify_owner BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE tasks ADD COLUMN automated_test_result VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_start_date DATE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employees ADD COLUMN retirement_plan_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN peer_review_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_sync_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN custom_field_1 VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN local_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN custom_field_2 VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN secondary_contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_recursive BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_budget_allocation NUMERIC(15,2)