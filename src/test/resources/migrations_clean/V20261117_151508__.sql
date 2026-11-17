DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    headcount_limit INTEGER,
    dept_code CHAR(5)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    hours_allocated INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO manager_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON departments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;

ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_system_alias VARCHAR(50);
ALTER TABLE departments ADD COLUMN remote_access_vpn_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN project_management_tool_id INTEGER;
ALTER TABLE departments ADD COLUMN physical_inventory_count INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN archive_retention_years INTEGER;

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_revenue NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hardware_requirements_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN external_contractor_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(100);

ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN performance_improvement_plan_flag BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN bonus_amount_eligible NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN growth_index_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN leadership_potential_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN technical_skill_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN soft_skill_rating INTEGER;

ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN;
ALTER TABLE office_locations ADD COLUMN public_transit_accessible BOOLEAN;
ALTER TABLE office_locations ADD COLUMN max_capacity INTEGER;
ALTER TABLE office_locations ADD COLUMN wifi_ssid_prefix VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN building_manager_email VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN cafeteria_available BOOLEAN;
ALTER TABLE office_locations ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE office_locations ADD COLUMN security_guard_present BOOLEAN;