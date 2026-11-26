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
    head_of_department VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    region_code VARCHAR(10),
    annual_audit_month INT,
    compliance_score INT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    remote_status BOOLEAN,
    emergency_contact_phone VARCHAR(20),
    skills TEXT[],
    years_of_experience INT
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    review_date DATE,
    rating INT,
    manager_comments TEXT,
    is_promotable BOOLEAN,
    bonus_eligible BOOLEAN,
    peer_review_score NUMERIC(5, 2),
    self_assessment_score NUMERIC(5, 2),
    training_hours_completed INT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INT,
    role_description TEXT,
    priority_level VARCHAR(50),
    is_billable BOOLEAN,
    client_name VARCHAR(255)
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT ALL ON departments TO manager_user;
GRANT ALL ON employees TO manager_user;
GRANT ALL ON employee_performance TO manager_user;
GRANT ALL ON project_assignments TO manager_user;
INSERT INTO departments (name, budget, head_of_department, office_location, region_code, annual_audit_month, compliance_score) 
VALUES ('Engineering', 5000000.00, 'Alice Smith', 'New York', 'US-NY', 1, 95);
INSERT INTO departments (name, budget, head_of_department, office_location, region_code, annual_audit_month, compliance_score) 
VALUES ('Marketing', 2500000.00, 'Bob Jones', 'London', 'UK-LON', 3, 88);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title, remote_status, emergency_contact_phone, skills, years_of_experience) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, 'Senior Developer', TRUE, '555-0101', ARRAY['Java', 'SQL', 'Python'], 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title, remote_status, emergency_contact_phone, skills, years_of_experience) 
VALUES ('Jane', 'Roe', 'jane.roe@corp.com', 2, '2021-03-22', 85000, 'Campaign Manager', FALSE, '555-0102', ARRAY['SEO', 'Copywriting'], 4);
INSERT INTO employee_performance (employee_id, review_date, rating, manager_comments, is_promotable, bonus_eligible, peer_review_score, self_assessment_score, training_hours_completed) 
VALUES (1, '2023-12-01', 5, 'Excellent technical leadership.', TRUE, TRUE, 4.8, 4.9, 40);
INSERT INTO employee_performance (employee_id, review_date, rating, manager_comments, is_promotable, bonus_eligible, peer_review_score, self_assessment_score, training_hours_completed) 
VALUES (2, '2023-12-05', 4, 'Great campaign execution.', TRUE, TRUE, 4.2, 4.5, 30);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage, role_description, priority_level, is_billable, client_name) 
VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 100, 'System Architecture', 'High', TRUE, 'Global Tech');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage, role_description, priority_level, is_billable, client_name) 
VALUES (2, 'Spring Launch', '2024-02-01', '2024-06-01', 80, 'Campaign Lead', 'Medium', TRUE, 'Retail Inc');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_count INT;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_vendor VARCHAR(100);
ALTER TABLE departments ADD COLUMN secondary_vendor VARCHAR(100);
ALTER TABLE departments ADD COLUMN has_parking_access BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE employee_performance ADD COLUMN goal_setting_date DATE;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN disciplinary_record BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN awards_received TEXT;
ALTER TABLE employee_performance ADD COLUMN mentor_assigned VARCHAR(100);