DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    office_floor INT,
    building_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INT,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority_level INT,
    is_billable BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    contract_value INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    hours_estimated INT,
    hours_actual INT,
    is_completed BOOLEAN DEFAULT FALSE,
    task_category VARCHAR(100),
    notes TEXT,
    complexity_score INT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    percent_allocation INT,
    is_lead BOOLEAN DEFAULT FALSE,
    remarks TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT viewer_role TO app_user;

INSERT INTO departments (name, location, budget, office_floor, building_code) VALUES ('Engineering', 'New York', 5000000, 5, 'A1');
INSERT INTO departments (name, location, budget, office_floor, building_code) VALUES ('Sales', 'Chicago', 2000000, 2, 'B2');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john@example.com', '2020-01-01', 90000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane@example.com', '2021-05-15', 85000, 'Project Manager');
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Cloud Migration', 'Migrating legacy apps to cloud', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, hours_estimated, complexity_score) VALUES (1, 'Data Backup', 20, 5);
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_extension VARCHAR(5);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN review_cycle_days INT;
ALTER TABLE project_assignments ADD COLUMN skill_set_used TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE departments ADD COLUMN head_office_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN transition_date DATE;
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN sustainability_rating INT;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_goal VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN conflict_of_interest_declaration BOOLEAN;
ALTER TABLE departments ADD COLUMN hazardous_zone BOOLEAN;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN total_milestones INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_assignments ADD COLUMN mentor_id INT;
ALTER TABLE departments ADD COLUMN climate_control_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INT;
ALTER TABLE departments ADD COLUMN reception_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN training_requirements TEXT;
ALTER TABLE departments ADD COLUMN courier_service_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_visibility_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN critical_path_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN fire_safety_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE project_tasks ADD COLUMN time_log_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_retention_policy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN cleaning_crew_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(256);
ALTER TABLE projects ADD COLUMN access_level_required INT;
ALTER TABLE project_tasks ADD COLUMN effort_variance INT;
ALTER TABLE project_assignments ADD COLUMN travel_allowance_approved BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_test_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hoteling_seat_number VARCHAR(10)