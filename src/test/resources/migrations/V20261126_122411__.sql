DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(12, 2),
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    salary INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 0,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER,
    estimated_hours INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON roles TO report_viewer;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_spot BOOLEAN;
ALTER TABLE employees ADD COLUMN shift_start TIME;
ALTER TABLE employees ADD COLUMN shift_end TIME;
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE employees ADD COLUMN sabbatical_taken BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_primary VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_secondary VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN secondary_lead INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN platform_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN security_review_date DATE;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan BOOLEAN;
ALTER TABLE projects ADD COLUMN team_capacity_units INTEGER;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(50);
ALTER TABLE departments ADD COLUMN support_hours_start TIME;
ALTER TABLE departments ADD COLUMN support_hours_end TIME;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN average_desk_size INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_index INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE departments ADD COLUMN printer_pool_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_access BOOLEAN;
ALTER TABLE departments ADD COLUMN visitor_protocol_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_crew_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;

INSERT INTO roles (role_id, role_name) VALUES (1, 'Intern'), (2, 'Developer'), (3, 'Manager'), (4, 'Director');
INSERT INTO departments (dept_id, dept_name) VALUES (101, 'Engineering'), (102, 'Sales'), (103, 'Human Resources');