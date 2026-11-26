DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    office_name VARCHAR(255) NOT NULL,
    street_address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    capacity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    established_date DATE,
    department_code VARCHAR(10) UNIQUE,
    headcount_limit INTEGER
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(50),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_details(emp_id),
    budget_allocation INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    deadline DATE,
    completion_percentage INTEGER,
    tags TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE,
    is_billable BOOLEAN DEFAULT TRUE
);

INSERT INTO office_locations (location_id, office_name, city, country) VALUES (1, 'HQ', 'Berlin', 'Germany');
INSERT INTO departments (dept_id, dept_name, location_id, department_code) VALUES (1, 'Engineering', 1, 'ENG');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Jane', 'Doe', 'jane.doe@corp.com', 1);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (500, 'Cloud Migration', 101);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN gender VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN driving_license VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN skill_set TEXT;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN languages_spoken TEXT;
ALTER TABLE employee_details ADD COLUMN work_permit_status VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN office_desk_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employee_details ADD COLUMN reference_check_status BOOLEAN;
ALTER TABLE employee_details ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN total_square_footage INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_kwh INTEGER;
ALTER TABLE departments ADD COLUMN network_subnet VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(100);
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE departments ADD COLUMN key_card_access_level VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN elevator_access BOOLEAN;
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE office_locations ADD COLUMN smoking_area_available BOOLEAN;
ALTER TABLE office_locations ADD COLUMN cleaning_service_provider VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN security_provider VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN emergency_evacuation_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_charter_link TEXT;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_contractor_count INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN software_stack_overview TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours_effort INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;