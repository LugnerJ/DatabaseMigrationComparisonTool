DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(50),
    established_date DATE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    email VARCHAR(255) UNIQUE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (name, budget, location_code, established_date) VALUES ('Engineering', 500000.00, 'NYC-01', '2020-01-01');
INSERT INTO departments (name, budget, location_code, established_date) VALUES ('Marketing', 250000.00, 'LAX-02', '2021-05-15');
INSERT INTO departments (name, budget, location_code, established_date) VALUES ('Sales', 300000.00, 'CHI-03', '2019-11-20');
INSERT INTO departments (name, budget, location_code, established_date) VALUES ('HR', 150000.00, 'SEA-04', '2018-03-10');
INSERT INTO departments (name, budget, location_code, established_date) VALUES ('Operations', 400000.00, 'MIA-05', '2022-07-22');
INSERT INTO employees (first_name, last_name, department_id, hire_date, salary, job_title, email) VALUES ('Alice', 'Smith', 1, '2020-02-01', 95000, 'Senior Developer', 'alice@company.com');
INSERT INTO employees (first_name, last_name, department_id, hire_date, salary, job_title, email) VALUES ('Bob', 'Johnson', 1, '2020-03-01', 92000, 'Developer', 'bob@company.com');
INSERT INTO employees (first_name, last_name, department_id, hire_date, salary, job_title, email) VALUES ('Charlie', 'Brown', 2, '2021-06-01', 75000, 'Marketing Specialist', 'charlie@company.com');
INSERT INTO employees (first_name, last_name, department_id, hire_date, salary, job_title, email) VALUES ('Diana', 'Prince', 3, '2019-12-01', 85000, 'Sales Lead', 'diana@company.com');
INSERT INTO employees (first_name, last_name, department_id, hire_date, salary, job_title, email) VALUES ('Edward', 'Norton', 4, '2018-04-01', 65000, 'HR Coordinator', 'edward@company.com');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-01-01', 5, 'Excellent work', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-01-01', 4, 'Good performance', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (3, '2023-01-01', 4, 'Steady progress', 'Manager B');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (4, '2023-01-01', 5, 'High sales target met', 'Manager C');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (5, '2023-01-01', 3, 'Needs improvement', 'Manager D');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (2, 'API Refactor', '2023-02-01', '2023-08-01', 50);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (3, 'Social Media Campaign', '2023-03-01', '2023-06-01', 80);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (4, 'Enterprise Sales', '2023-01-01', '2024-01-01', 100);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (5, 'Recruitment Drive', '2023-04-01', '2023-07-01', 40);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN internal_project_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(255);
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE departments ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE employees RENAME COLUMN job_title TO current_designation;
ALTER TABLE departments RENAME COLUMN name TO department_label;
ALTER TABLE employee_performance RENAME COLUMN comments TO performance_feedback;
ALTER TABLE project_assignments RENAME COLUMN project_name TO engagement_name;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE departments ADD COLUMN max_employee_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_per_hour NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN total_achievements INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN lead_architect VARCHAR(255);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN elevator_access BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN yearly_goal_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_representative VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN soft_skills_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_hours_budget INTEGER;
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN leadership_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN infrastructure_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE employee_performance ADD COLUMN technical_competency_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN deployment_environment VARCHAR(100);
ALTER TABLE employees ADD COLUMN commute_mode VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE employee_performance ADD COLUMN future_potential_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN data_security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN waste_management_zone VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN attendance_reliability_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN disaster_recovery_plan_ready BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN stress_management_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN documentation_completeness_percentage INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE departments ADD COLUMN power_grid_zone VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN punctuality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hardware_requirements_list TEXT;
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internet_provider_name VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN collaboration_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN software_stack_dependencies TEXT;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_spaces_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN customer_satisfaction_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN testing_phase_duration_days INTEGER;
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN key_card_access_restricted BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN problem_solving_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN quality_assurance_lead_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_guard_station_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN communication_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_launch_date DATE;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN HVAC_service_date DATE;
ALTER TABLE employee_performance ADD COLUMN time_management_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN final_delivery_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN innovation_contribution_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE departments ADD COLUMN cafeteria_capacity INTEGER;
ALTER TABLE employee_performance ADD COLUMN adaptability_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_audit_status VARCHAR(50)