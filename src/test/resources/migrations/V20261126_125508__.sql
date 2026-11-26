DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    ssn VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    blood_type VARCHAR(5)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON system_logs TO data_analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2022-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2023-03-22');
INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Requirement Analysis', '2024-03-01');
INSERT INTO project_tasks (project_id, description, assigned_to) VALUES (1, 'Setup cloud environment', 1);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO system_logs (log_level, message, user_name) VALUES ('INFO', 'User John Doe logged in', 'admin');
INSERT INTO system_logs (log_level, message, user_name) VALUES ('DEBUG', 'Started project task 1', 'manager');
INSERT INTO system_logs (log_level, message, user_name) VALUES ('WARN', 'Budget threshold reached for Engineering', 'system');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employee_details ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE system_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
ALTER TABLE employee_details ADD COLUMN LinkedIn_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN website VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE system_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employee_details ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN component_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN start_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE system_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_by_user_id INTEGER;
ALTER TABLE system_logs ADD COLUMN severity_score INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE system_logs ADD COLUMN browser_info TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE system_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN time_off_taken BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_count INTEGER;
ALTER TABLE system_logs ADD COLUMN request_path TEXT;