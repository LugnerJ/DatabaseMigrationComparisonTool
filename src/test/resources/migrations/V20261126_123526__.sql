DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    base_salary NUMERIC(12, 2)
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON employee_performance TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'HR', 150000.00, 'London');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'Finance', 300000.00, 'Tokyo');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, base_salary) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, base_salary) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, base_salary) VALUES (103, 2, 'Robert', 'Brown', 'robert.brown@corp.com', '2019-11-05', 65000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, base_salary) VALUES (104, 3, 'Emily', 'Davis', 'emily.davis@corp.com', '2022-06-12', 78000.00);
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments) VALUES (1, 101, '2023-01-10', 5, 'Excellent performance');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments) VALUES (2, 102, '2023-01-12', 4, 'Very good results');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments) VALUES (3, 103, '2023-02-01', 3, 'Satisfactory');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date) VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date) VALUES (2, 102, 'AI Development', '2023-02-01', '2024-02-01');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date) VALUES (3, 104, 'Audit 2023', '2023-03-01', '2023-06-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_attainment FLOAT;
ALTER TABLE employees RENAME COLUMN base_salary TO salary;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_intern BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN department_sponsoring INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN room_number_range VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN dependency_on_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN probation_status BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN certification_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN team_contribution_index FLOAT;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN safety_rating_level INTEGER;
ALTER TABLE departments ADD COLUMN waste_reduction_target_percent FLOAT;
ALTER TABLE departments ADD COLUMN energy_consumption_tier INTEGER;
ALTER TABLE project_assignments ADD COLUMN technical_debt_index FLOAT;
ALTER TABLE project_assignments ADD COLUMN sprint_velocity_target INTEGER;
ALTER TABLE project_assignments ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN leadership_potential_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN technical_competency_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN communication_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN emotional_intelligence_score INTEGER;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_access_group_ids VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE departments ADD COLUMN procurement_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN inventory_management_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN conference_room_capacity_max INTEGER;
ALTER TABLE project_assignments ADD COLUMN architectural_design_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN sustainability_initiative_ref VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN career_path_interest_areas TEXT;
ALTER TABLE employee_performance ADD COLUMN mobility_willingness_flag BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN remote_work_compatibility_index FLOAT;
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_base_timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN local_holiday_calendar_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control_zone_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_warden_id INTEGER;
ALTER TABLE departments ADD COLUMN evacuation_assembly_point VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN launch_date_estimate DATE;
ALTER TABLE project_assignments ADD COLUMN maintenance_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN sunset_planned_date DATE;
ALTER TABLE project_assignments ADD COLUMN sunset_phase_description TEXT;
ALTER TABLE employee_performance ADD COLUMN bonus_percentage_recommended FLOAT;
ALTER TABLE employee_performance ADD COLUMN stock_option_eligibility_flag BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN sabbatical_track_active BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN mentor_meeting_frequency_days INTEGER