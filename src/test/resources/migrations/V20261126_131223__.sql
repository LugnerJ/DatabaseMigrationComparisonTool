DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS audit_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER audit_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    cost_center_identifier INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email_address VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    base_salary NUMERIC(12, 2),
    employment_type VARCHAR(20),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    review_date DATE NOT NULL,
    performance_score INTEGER,
    manager_comments TEXT,
    reviewer_name VARCHAR(100),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    allocation_percentage INTEGER DEFAULT 100,
    role_description VARCHAR(255)
);

INSERT INTO company_departments (department_name, department_code, cost_center_identifier) VALUES ('Research and Development', 'RD-01', 1001);
INSERT INTO company_departments (department_name, department_code, cost_center_identifier) VALUES ('Human Resources', 'HR-01', 1002);
INSERT INTO company_departments (department_name, department_code, cost_center_identifier) VALUES ('Finance', 'FN-01', 1003);

GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

GRANT ALL PRIVILEGES ON company_departments TO audit_manager;
GRANT ALL PRIVILEGES ON employee_records TO audit_manager;
GRANT ALL PRIVILEGES ON employee_performance TO audit_manager;
GRANT ALL PRIVILEGES ON project_assignments TO audit_manager;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN termination_date DATE;
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(20);

ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN development_plan_status VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN goal_alignment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN cultural_fit_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN leadership_potential_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN technical_skill_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN communication_skill_rating INTEGER;

ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN actual_hours_logged NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_list_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;

ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN budget_cap NUMERIC(18, 2);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(150);
ALTER TABLE company_departments ADD COLUMN internal_website_url VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN site_location_city VARCHAR(100);