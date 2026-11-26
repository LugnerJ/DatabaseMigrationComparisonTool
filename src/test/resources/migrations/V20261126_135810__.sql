DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    headquarters_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN,
    years_of_experience INTEGER
);
CREATE TABLE employee_performance_metrics (
    metric_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_period_start DATE,
    review_period_end DATE,
    kpi_score NUMERIC(5, 2),
    feedback_text TEXT,
    reviewer_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(200),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance_metrics TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, '2020-01-01', TRUE, 'ENG001');
INSERT INTO departments VALUES (2, 'Human Resources', 'London', 200000.00, '2019-05-15', TRUE, 'HR001');
INSERT INTO departments VALUES (3, 'Sales', 'San Francisco', 300000.00, '2021-03-10', TRUE, 'SAL001');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-02-01', 95000.00, 1, 'Software Engineer', TRUE, 5);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2020-06-15', 85000.00, 1, 'Developer', FALSE, 3);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', '2021-01-20', 70000.00, 2, 'HR Specialist', FALSE, 2);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana.prince@company.com', '2021-04-12', 110000.00, 3, 'Sales Manager', TRUE, 7);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'edward.norton@company.com', '2022-09-01', 75000.00, 3, 'Sales Representative', FALSE, 1);
INSERT INTO employee_performance_metrics VALUES (1, 101, '2023-01-01', '2023-12-31', 9.5, 'Excellent leadership', 104, CURRENT_TIMESTAMP);
INSERT INTO employee_performance_metrics VALUES (2, 102, '2023-01-01', '2023-12-31', 8.2, 'Steady performance', 101, CURRENT_TIMESTAMP);
INSERT INTO employee_performance_metrics VALUES (3, 103, '2023-01-01', '2023-12-31', 7.8, 'Improving communication', 104, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (501, 101, 'Cloud Migration', 160, '2024-01-01', '2024-06-30', 'Active');
INSERT INTO project_assignments VALUES (502, 102, 'Internal Tools', 120, '2024-02-01', '2024-08-30', 'Active');
INSERT INTO project_assignments VALUES (503, 104, 'Global Expansion', 200, '2024-03-01', '2024-12-31', 'Planning');
INSERT INTO project_assignments VALUES (504, 105, 'Regional Sales', 100, '2024-01-15', '2024-05-15', 'Completed');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Associate';
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN summary_notes TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DATA TYPE NUMERIC(15, 2);
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO family_name;
ALTER TABLE staff_directory ALTER COLUMN email SET NOT NULL;
ALTER TABLE staff_directory ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE staff_directory ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments RENAME COLUMN department_name TO unit_name;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_funding_source VARCHAR(100);
ALTER TABLE employee_performance_metrics ADD COLUMN target_goal_reached BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_review_score INTEGER;
ALTER TABLE staff_directory ADD COLUMN home_address VARCHAR(500);
ALTER TABLE staff_directory ADD COLUMN nationality VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE staff_directory ADD COLUMN vaccination_status BOOLEAN;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE departments ADD COLUMN janitorial_service_provider VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN technical_skill_rating INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN leadership_potential_rating INTEGER;
ALTER TABLE staff_directory ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level_access INTEGER;
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance_metrics ADD COLUMN attendance_rating INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN conflict_resolution_rating INTEGER;
ALTER TABLE staff_directory ADD COLUMN spouse_name VARCHAR(200);
ALTER TABLE staff_directory ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE staff_directory ADD COLUMN highest_degree_earned VARCHAR(200);
ALTER TABLE departments ADD COLUMN elevator_access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN total_budget_approved NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employee_performance_metrics ADD COLUMN stress_management_rating INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN creativity_rating INTEGER;
ALTER TABLE staff_directory ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN has_kitchen_facility BOOLEAN;
ALTER TABLE departments ADD COLUMN has_gym_access BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN steering_committee_member VARCHAR(200);
ALTER TABLE employee_performance_metrics ADD COLUMN adaptability_rating INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN communication_rating INTEGER;
ALTER TABLE staff_directory ADD COLUMN office_desk_id VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN ip_phone_extension VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN computer_asset_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN documentation_url VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN mentoring_hours_contributed NUMERIC(5, 1);
ALTER TABLE employee_performance_metrics ADD COLUMN volunteer_hours_contributed NUMERIC(5, 1);
ALTER TABLE staff_directory ADD COLUMN access_badge_number VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN locker_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_network_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN printer_model_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN stakeholder_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN compliance_review_status VARCHAR(50);
ALTER TABLE employee_performance_metrics ADD COLUMN self_improvement_budget_used NUMERIC(10, 2);
ALTER TABLE employee_performance_metrics ADD COLUMN certifications_obtained INTEGER;
ALTER TABLE staff_directory ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE staff_directory ADD COLUMN local_holiday_calendar VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN preferred_working_hours VARCHAR(100)