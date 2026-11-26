DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS admin_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    zip_code VARCHAR(20),
    region VARCHAR(50),
    building_name VARCHAR(255),
    floor_number INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    personal_email VARCHAR(255),
    home_phone VARCHAR(50)
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT,
    bonus_amount NUMERIC(12, 2),
    achieved_goals BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    comments VARCHAR(500)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(100);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN dependency_list TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_software_tools TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN corporate_vision_statement TEXT;
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN environmental_compliance_status VARCHAR(100);

ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE office_locations ADD COLUMN security_guard_present BOOLEAN;
ALTER TABLE office_locations ADD COLUMN access_code_required BOOLEAN;
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN heating_system_type VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN cooling_system_type VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN canteen_available BOOLEAN;
ALTER TABLE office_locations ADD COLUMN nearby_public_transport_lines TEXT;

ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN career_path_alignment VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN skills_gained_during_period TEXT;
ALTER TABLE employee_performance ADD COLUMN areas_for_improvement TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN external_certification_earned VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN overall_satisfaction_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN performance_category VARCHAR(50);