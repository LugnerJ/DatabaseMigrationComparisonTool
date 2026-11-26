DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS company_departments;
DROP ROLE IF EXISTS hr_manager_role;
DROP ROLE IF EXISTS hr_staff_user;
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    cost_center_code INTEGER UNIQUE NOT NULL,
    head_of_department VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    description TEXT
);
CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary_grade INTEGER,
    job_title VARCHAR(150),
    department_id INTEGER REFERENCES company_departments(department_id),
    employment_status VARCHAR(50),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    address_line_1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    review_date DATE NOT NULL,
    reviewer_name VARCHAR(255),
    rating_score INTEGER,
    comments TEXT,
    goal_met_percentage NUMERIC(5, 2),
    next_review_date DATE,
    created_by VARCHAR(100),
    archive_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    role_in_project VARCHAR(150),
    project_priority VARCHAR(20),
    allocated_hours INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER,
    project_notes TEXT,
    internal_ref_id VARCHAR(50)
);
CREATE ROLE hr_manager_role;
CREATE ROLE hr_staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT hr_manager_role TO hr_staff_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_manager_role;
INSERT INTO company_departments (department_name, cost_center_code, head_of_department, budget_allocation, office_location, description)
VALUES ('Engineering', 101, 'Jane Doe', 500000.00, 'Building A', 'Software Development Team');
INSERT INTO company_departments (department_name, cost_center_code, head_of_department, budget_allocation, office_location, description)
VALUES ('Human Resources', 102, 'John Smith', 200000.00, 'Building B', 'Recruitment and Personnel');
INSERT INTO company_departments (department_name, cost_center_code, head_of_department, budget_allocation, office_location, description)
VALUES ('Marketing', 103, 'Alice Brown', 300000.00, 'Building C', 'Brand Promotion');
INSERT INTO company_departments (department_name, cost_center_code, head_of_department, budget_allocation, office_location, description)
VALUES ('Sales', 104, 'Bob White', 400000.00, 'Building D', 'Revenue Generation');
INSERT INTO company_departments (department_name, cost_center_code, head_of_department, budget_allocation, office_location, description)
VALUES ('Operations', 105, 'Charlie Green', 600000.00, 'Building E', 'Internal Processes');
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, job_title, city)
VALUES ('Alan', 'Turing', 'alan.t@company.com', '2020-01-15', 1, 'Senior Developer', 'London');
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, job_title, city)
VALUES ('Ada', 'Lovelace', 'ada.l@company.com', '2021-03-22', 1, 'Systems Architect', 'London');
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, job_title, city)
VALUES ('Grace', 'Hopper', 'grace.h@company.com', '2019-11-10', 2, 'HR Manager', 'New York');
INSERT INTO employee_performance_logs (employee_id, review_date, reviewer_name, rating_score, comments, goal_met_percentage)
VALUES (1, '2023-01-01', 'Admin', 5, 'Excellent contributions', 95.00);
INSERT INTO employee_performance_logs (employee_id, review_date, reviewer_name, rating_score, comments, goal_met_percentage)
VALUES (2, '2023-01-05', 'Admin', 5, 'Highly innovative approach', 98.50);
INSERT INTO project_assignments (employee_id, project_name, start_date, role_in_project, allocated_hours)
VALUES (1, 'Cloud Migration', '2023-02-01', 'Lead Dev', 160);
INSERT INTO project_assignments (employee_id, project_name, start_date, role_in_project, allocated_hours)
VALUES (2, 'AI Integration', '2023-02-15', 'Architect', 120);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN is_remote BOOLEAN;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_external_facing BOOLEAN;
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN working_days TEXT;
ALTER TABLE company_departments ADD COLUMN daily_start_time TIME;
ALTER TABLE company_departments ADD COLUMN daily_end_time TIME;
ALTER TABLE company_departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_manager VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN technology_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN budget_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN kpi_target_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN closure_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN improvement_areas TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_feedback TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN promotion_recommendation BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN training_recommended BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN bonus_amount NUMERIC(12, 2);
ALTER TABLE employee_performance_logs ADD COLUMN disciplinary_record BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN mentor_name VARCHAR(255);
ALTER TABLE employee_performance_logs ADD COLUMN project_impact_rating INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN attendance_reliability_score INTEGER