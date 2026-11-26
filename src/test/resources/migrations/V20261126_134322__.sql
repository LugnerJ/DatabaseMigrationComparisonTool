DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    completion_percentage INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO company_departments (dept_name, location_city, budget_allocation) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO company_departments (dept_name, location_city, budget_allocation) VALUES ('Sales', 'London', 300000.00);
INSERT INTO company_departments (dept_name, location_city, budget_allocation) VALUES ('Human Resources', 'Paris', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 75000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 68000.00, 'SAL');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 72000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-07-10', 85000.00, 'HR');

INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Mobile App Redesign', '2023-06-01', '2024-06-01', 'PLANNING', 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage) VALUES (1, 'Database Schema Design', 40.00, 35.00, 100);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage) VALUES (1, 'API Development', 120.00, 80.00, 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage) VALUES (2, 'User Research', 30.00, 10.00, 30);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Sales Representative');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE company_departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN definition_of_done TEXT;
ALTER TABLE company_departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN work_station_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN janitorial_service_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN vision_plan_id INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE company_departments ADD COLUMN primary_it_support_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN gym_membership_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_assignment VARCHAR(20);
ALTER TABLE projects ADD COLUMN technology_stack_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE company_departments ADD COLUMN lounge_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(4, 1);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE company_departments ADD COLUMN printer_model_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN vending_machine_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN global_impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(8, 2);
ALTER TABLE company_departments ADD COLUMN fire_safety_warden_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_privacy_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_entry_count INTEGER;
ALTER TABLE company_departments ADD COLUMN coffee_machine_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_folder_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN public_key_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN patent_filing_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN reception_desk_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_list_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_dependency_chain TEXT;
ALTER TABLE company_departments ADD COLUMN elevator_access_level VARCHAR(20)