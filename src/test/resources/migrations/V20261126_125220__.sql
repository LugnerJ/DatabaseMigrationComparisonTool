DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10) DEFAULT 'EMEA',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    budget_limit NUMERIC(15, 2) DEFAULT 0.00,
    dept_head VARCHAR(255)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER DEFAULT 0,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNED',
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    hours_allocated INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN base_hours_weekly INTEGER DEFAULT 40;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN office_room_count INTEGER;
ALTER TABLE departments ADD COLUMN floor_area_sqm NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_revenue NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN lead_architect VARCHAR(255);
ALTER TABLE projects ADD COLUMN qa_lead VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN vacation_coverage_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN seniority_grade VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN transition_date DATE;
ALTER TABLE locations ADD COLUMN street_name VARCHAR(255);
ALTER TABLE locations ADD COLUMN city_name VARCHAR(100);
ALTER TABLE locations ADD COLUMN state_province VARCHAR(100);
ALTER TABLE locations ADD COLUMN country_iso VARCHAR(5);
ALTER TABLE locations ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE locations ADD COLUMN local_currency VARCHAR(10);
ALTER TABLE locations ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE locations ADD COLUMN parking_available BOOLEAN DEFAULT TRUE;
ALTER TABLE locations ADD COLUMN canteen_available BOOLEAN DEFAULT FALSE;
ALTER TABLE locations ADD COLUMN gym_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN deadline_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE employee_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employee_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN documentation_url TEXT;