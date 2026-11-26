DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS analytics_user;
CREATE TABLE company_branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    branch_location VARCHAR(255),
    established_date DATE,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_capacity INT,
    region_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    branch_id INT REFERENCES company_branches(branch_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    status VARCHAR(20)
);
CREATE TABLE employee_skills (
    skill_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INT,
    certification_date DATE
);
CREATE TABLE employee_performance_logs (
    log_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    performance_score INT,
    reviewer_name VARCHAR(100),
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    allocated_hours INT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON company_branches TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_skills TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance_logs TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON company_branches TO analytics_user;
GRANT SELECT ON departments TO analytics_user;
GRANT SELECT ON employees TO analytics_user;
GRANT SELECT ON employee_skills TO analytics_user;
GRANT SELECT ON employee_performance_logs TO analytics_user;
GRANT SELECT ON project_assignments TO analytics_user;
INSERT INTO company_branches VALUES (1, 'Headquarters', 'New York', '2000-01-01', 'hq@corp.com', TRUE, 500, 'US-NY');
INSERT INTO departments VALUES (1, 1, 'Engineering', 5000000.00, 'Jane Doe', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 1, 'John', 'Smith', 'jsmith@corp.com', '2020-05-15', 85000.00, 'Software Engineer', 'Active');
INSERT INTO employee_skills VALUES (1, 101, 'PostgreSQL', 5, '2021-06-01');
INSERT INTO employee_performance_logs VALUES (1, 101, '2023-12-01', 9, 'Manager', 'Excellent performance');
INSERT INTO project_assignments VALUES (1, 101, 'Migration Project', '2024-01-01', '2024-12-31', 40);
INSERT INTO company_branches VALUES (2, 'Branch Office', 'London', '2010-02-15', 'lon@corp.com', TRUE, 200, 'UK-LDN');
INSERT INTO departments VALUES (2, 2, 'Sales', 2000000.00, 'Bob Wilson', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (102, 2, 'Alice', 'Brown', 'abrown@corp.com', '2021-08-20', 75000.00, 'Sales Lead', 'Active');
INSERT INTO employee_skills VALUES (2, 102, 'Communication', 4, '2022-01-10');
INSERT INTO employee_performance_logs VALUES (2, 102, '2023-11-15', 8, 'Manager', 'Good performance');
INSERT INTO project_assignments VALUES (2, 102, 'European Expansion', '2024-02-01', '2025-01-01', 30);
INSERT INTO company_branches VALUES (3, 'Development Hub', 'Berlin', '2015-03-10', 'ber@corp.com', TRUE, 150, 'DE-BER');
INSERT INTO departments VALUES (3, 3, 'DevOps', 3000000.00, 'Hans Schmidt', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 3, 'Charlie', 'Davis', 'cdavis@corp.com', '2019-09-05', 90000.00, 'DevOps Engineer', 'Active');
INSERT INTO employee_skills VALUES (3, 103, 'Cloud Computing', 5, '2020-11-20');
INSERT INTO employee_performance_logs VALUES (3, 103, '2023-10-10', 9, 'Manager', 'Highly reliable');
INSERT INTO project_assignments VALUES (3, 103, 'Infrastructure Upgrade', '2024-03-01', '2024-09-01', 50);
INSERT INTO company_branches VALUES (4, 'Marketing Office', 'Paris', '2018-04-20', 'par@corp.com', TRUE, 100, 'FR-PAR');
INSERT INTO departments VALUES (4, 4, 'Marketing', 1500000.00, 'Marie Laurent', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (104, 4, 'Eve', 'Evans', 'eevans@corp.com', '2022-01-10', 65000.00, 'Marketing Analyst', 'Active');
INSERT INTO employee_skills VALUES (4, 104, 'Data Visualization', 4, '2022-05-12');
INSERT INTO employee_performance_logs VALUES (4, 104, '2023-09-05', 7, 'Manager', 'Shows potential');
INSERT INTO project_assignments VALUES (4, 104, 'Campaign Launch', '2024-04-01', '2024-06-01', 20);
INSERT INTO company_branches VALUES (5, 'Support Hub', 'Tokyo', '2012-06-30', 'tok@corp.com', TRUE, 300, 'JP-TOK');
INSERT INTO departments VALUES (5, 5, 'Support', 1000000.00, 'Kenji Sato', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (105, 5, 'Frank', 'Foster', 'ffoster@corp.com', '2023-02-15', 55000.00, 'Support Agent', 'Active');
INSERT INTO employee_skills VALUES (5, 105, 'Problem Solving', 5, '2023-07-01');
INSERT INTO employee_performance_logs VALUES (5, 105, '2023-08-01', 8, 'Manager', 'Quick learner');
INSERT INTO project_assignments VALUES (5, 105, 'Customer Retention', '2024-05-01', '2024-11-01', 25);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE company_branches ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_skills ADD COLUMN certification_number VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_id INT;
ALTER TABLE project_assignments ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(30);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE company_branches ADD COLUMN manager_id INT;
ALTER TABLE company_branches ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN review_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN exit_reason TEXT;
ALTER TABLE company_branches ADD COLUMN square_footage INT;
ALTER TABLE company_branches ADD COLUMN has_parking BOOLEAN;
ALTER TABLE company_branches ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE company_branches ADD COLUMN last_audit_date DATE;
ALTER TABLE company_branches ADD COLUMN security_level INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN meeting_room_count INT;
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE departments ADD COLUMN wiki_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employee_skills ADD COLUMN is_active_skill BOOLEAN;
ALTER TABLE employee_skills ADD COLUMN years_of_experience INT;
ALTER TABLE employee_skills ADD COLUMN source_of_skill VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN goal_achievement_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance_logs ADD COLUMN training_recommendations TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INT;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN hours_logged INT;
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN delivery_manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN invoice_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN region_impact VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_sector VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN status_update_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN project_objective TEXT;
ALTER TABLE project_assignments ADD COLUMN key_milestones TEXT;
ALTER TABLE project_assignments ADD COLUMN tools_used TEXT;
ALTER TABLE project_assignments ADD COLUMN dependency_list TEXT;
ALTER TABLE project_assignments ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN stakeholder_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN lessons_learned TEXT;
ALTER TABLE project_assignments ADD COLUMN team_size INT;
ALTER TABLE project_assignments ADD COLUMN budget_variance NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN resource_utilization_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN project_owner VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN launch_date DATE;
ALTER TABLE project_assignments ADD COLUMN sunset_date DATE;
ALTER TABLE project_assignments ADD COLUMN platform_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN database_schema_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN retention_policy_years INT;
ALTER TABLE project_assignments ADD COLUMN archive_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_health_indicator VARCHAR(20)