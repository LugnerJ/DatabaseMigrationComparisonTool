DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    capacity INTEGER DEFAULT 100
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO staff_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT staff_role TO app_user;

INSERT INTO office_locations (name, address, capacity) VALUES ('HQ North', '123 Tech Lane', 500);
INSERT INTO office_locations (name, address, capacity) VALUES ('Branch East', '456 Innovation Way', 200);

INSERT INTO departments (dept_name, location_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Marketing', 2, 250000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Web Redesign', '2023-06-01', '2023-12-31', 2, 2);

INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (2, 3, 'Frontend Developer');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup Kubernetes', 2, '2023-11-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Design Homepage', 3, '2023-11-15 12:00:00', 20);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Final Review', 1, '2023-12-01 09:00:00', 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'CSS Refactor', 3, '2023-12-10 17:00:00', 30);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Documentation', 2, '2023-12-20 17:00:00', 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'User Testing', 3, '2023-12-25 17:00:00', 25);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Post-Mortem', 1, '2023-12-30 17:00:00', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Launch Prep', 3, '2023-12-28 17:00:00', 8);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Cleanup', 2, '2024-01-01 12:00:00', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Handover', 3, '2023-12-30 12:00:00', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN floor_count INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE office_locations ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE office_locations ADD COLUMN is_open_24_7 BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN square_footage INTEGER;
ALTER TABLE projects ADD COLUMN strategic_importance INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_members ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN parking_available BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN work_arrangement VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN amenities TEXT;
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'private';
ALTER TABLE office_locations ADD COLUMN internet_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE project_members ADD COLUMN activity_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE office_locations ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN security_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_reqs TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN climate_control_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_expiry DATE;
ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER DEFAULT 1;
ALTER TABLE office_locations ADD COLUMN entrance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN local_tax_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE office_locations ADD COLUMN lobby_access_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN internal_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE office_locations ADD COLUMN evacuation_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_certificate_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN fire_safety_grade VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE departments ADD COLUMN workspace_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_check_passed BOOLEAN DEFAULT FALSE