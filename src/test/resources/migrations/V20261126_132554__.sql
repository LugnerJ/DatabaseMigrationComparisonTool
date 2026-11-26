DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    city_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    building_code VARCHAR(10),
    floor_number INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INT REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    head_of_dept VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    performance_score FLOAT,
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    priority_level INT,
    estimated_hours INT,
    deadline DATE,
    status_code VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    assigned_date DATE,
    notes TEXT,
    allocated_budget INT,
    is_billable BOOLEAN,
    review_status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON office_locations TO read_only_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
INSERT INTO office_locations (location_id, city_name, country_code, building_code, floor_number) VALUES (1, 'New York', 'US', 'NY01', 5);
INSERT INTO office_locations (location_id, city_name, country_code, building_code, floor_number) VALUES (2, 'London', 'UK', 'LD02', 2);
INSERT INTO office_locations (location_id, city_name, country_code, building_code, floor_number) VALUES (3, 'Berlin', 'DE', 'BE01', 1);
INSERT INTO departments (dept_id, dept_name, location_id, budget, head_of_dept) VALUES (10, 'Engineering', 1, 500000.00, 'Alice');
INSERT INTO departments (dept_id, dept_name, location_id, budget, head_of_dept) VALUES (20, 'Sales', 2, 300000.00, 'Bob');
INSERT INTO departments (dept_id, dept_name, location_id, budget, head_of_dept) VALUES (30, 'HR', 3, 100000.00, 'Charlie');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_score) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 10, '2020-01-01', 80000, 4.5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_score) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 20, '2021-03-15', 75000, 4.8);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_score) VALUES (103, 'Mike', 'Brown', 'mbrown@corp.com', 10, '2022-07-20', 85000, 4.2);
INSERT INTO tasks (task_id, emp_id, title, priority_level, estimated_hours, deadline, status_code) VALUES (1, 101, 'Database Migration', 1, 40, '2023-12-31', 'OPEN');
INSERT INTO tasks (task_id, emp_id, title, priority_level, estimated_hours, deadline, status_code) VALUES (2, 102, 'Sales Report', 2, 20, '2023-11-30', 'IN_PROGRESS');
INSERT INTO tasks (task_id, emp_id, title, priority_level, estimated_hours, deadline, status_code) VALUES (3, 103, 'Code Audit', 1, 60, '2024-01-15', 'PENDING');
INSERT INTO project_assignments (assignment_id, task_id, assigned_date, notes, allocated_budget, is_billable, review_status) VALUES (1, 1, '2023-10-01', 'High priority', 1000, TRUE, 'PENDING');
INSERT INTO project_assignments (assignment_id, task_id, assigned_date, notes, allocated_budget, is_billable, review_status) VALUES (2, 2, '2023-10-05', 'Mid priority', 500, FALSE, 'APPROVED');
INSERT INTO project_assignments (assignment_id, task_id, assigned_date, notes, allocated_budget, is_billable, review_status) VALUES (3, 3, '2023-10-10', 'External audit', 2000, TRUE, 'PENDING');
ALTER TABLE employees ADD COLUMN active_status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10) DEFAULT 'NA';
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(20) DEFAULT '00000';
ALTER TABLE tasks ADD COLUMN category VARCHAR(50) DEFAULT 'GENERAL';
ALTER TABLE project_assignments ADD COLUMN phase_number INT DEFAULT 1;
ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INT;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'JUNIOR';
ALTER TABLE tasks ADD COLUMN complexity_score INT DEFAULT 0;
ALTER TABLE office_locations ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE employees ALTER COLUMN performance_score SET DEFAULT 0.0;
ALTER TABLE tasks ALTER COLUMN status_code SET DEFAULT 'NEW';
ALTER TABLE office_locations ALTER COLUMN city_name SET NOT NULL;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN urgency_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE office_locations ADD COLUMN room_count INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN notes TYPE VARCHAR(500);
ALTER TABLE employees ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE office_locations ADD COLUMN public_access BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_assignments ADD COLUMN client_id INT;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN head_of_dept SET NOT NULL;
ALTER TABLE office_locations ALTER COLUMN country_code SET NOT NULL;
ALTER TABLE tasks ADD COLUMN risk_factor FLOAT DEFAULT 0.0;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN iso_country VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN building_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE office_locations ADD COLUMN safety_rating FLOAT DEFAULT 5.0;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN final_report_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE office_locations ADD COLUMN parking_available BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resource_assigned_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN client_approval_date DATE;
ALTER TABLE employees ADD COLUMN notes_history TEXT;
ALTER TABLE departments ADD COLUMN office_space_id INT;
ALTER TABLE office_locations ADD COLUMN climate_control_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'EN';
ALTER TABLE departments ADD COLUMN priority_order INT DEFAULT 1;
ALTER TABLE office_locations ADD COLUMN evacuation_floor_number INT;
ALTER TABLE tasks ADD COLUMN time_spent_hours INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN discount_percent INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN audit_trail_log TEXT;
ALTER TABLE office_locations ADD COLUMN building_security_tier INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN effort_variance FLOAT DEFAULT 0.0;
ALTER TABLE project_assignments ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE office_locations ADD COLUMN has_cafe BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN access_hours_start TIME;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN access_hours_end TIME;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_cost_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN security_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN submission_attempts INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN fire_safety_check_date DATE;
ALTER TABLE tasks ADD COLUMN task_sequence_number INT;
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(10);