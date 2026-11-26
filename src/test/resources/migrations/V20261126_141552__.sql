DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP USER IF EXISTS hr_admin_user;
DROP USER IF EXISTS report_viewer;
CREATE TABLE company_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    base_salary NUMERIC(15, 2),
    is_full_time BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE employee_skills (
    skill_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER,
    certification_date DATE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    feedback_text TEXT,
    reviewer_name VARCHAR(200)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin_user;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON employee_performance TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO company_roles (role_name, access_level) VALUES ('Manager', 5), ('Developer', 3), ('Analyst', 3), ('Intern', 1);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00), ('HR', 'Building B', 150000.00), ('Sales', 'Building C', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, role_id, base_salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, 1, 95000.00), ('Bob', 'Jones', 'bob.jones@corp.com', 1, 2, 80000.00), ('Charlie', 'Brown', 'charlie.brown@corp.com', 2, 3, 65000.00);
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (1, 'PostgreSQL', 5), (1, 'Java', 4), (2, 'Python', 4), (2, 'SQL', 5), (3, 'Excel', 5);
INSERT INTO employee_performance (emp_id, review_date, rating, feedback_text, reviewer_name) VALUES (1, '2023-12-01', 5, 'Excellent leadership skills.', 'Director Dave'), (2, '2023-12-01', 4, 'Very strong technical output.', 'Manager Alice'), (3, '2023-12-01', 4, 'Highly organized.', 'Manager Alice');
INSERT INTO project_assignments (emp_id, project_name, start_date, status) VALUES (1, 'Cloud Migration', '2024-01-01', 'Active'), (2, 'Data Pipeline', '2024-01-15', 'Active'), (3, 'Internal Audit', '2024-02-01', 'Pending');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_skills ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN project_manager VARCHAR(200);
ALTER TABLE company_roles ADD COLUMN description TEXT;
UPDATE employees SET middle_name = 'Jane' WHERE first_name = 'Alice';
UPDATE employees SET emergency_contact = 'John Doe' WHERE emp_id = 1;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'HR-001' WHERE dept_name = 'HR';
UPDATE departments SET internal_code = 'SAL-001' WHERE dept_name = 'Sales';
UPDATE project_assignments SET project_manager = 'Dave Director' WHERE project_name = 'Cloud Migration';
UPDATE company_roles SET description = 'Responsible for team oversight' WHERE role_name = 'Manager';
UPDATE company_roles SET description = 'Develops software solutions' WHERE role_name = 'Developer';
UPDATE company_roles SET description = 'Analyzes business data' WHERE role_name = 'Analyst';
UPDATE company_roles SET description = 'General support' WHERE role_name = 'Intern';
ALTER TABLE employees RENAME COLUMN base_salary TO salary_usd;
ALTER TABLE employee_performance RENAME COLUMN feedback_text TO detailed_review;
ALTER TABLE employees ALTER COLUMN salary_usd SET DEFAULT 0.00;
ALTER TABLE company_roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
INSERT INTO employees (first_name, last_name, email, dept_id, role_id, salary_usd) VALUES ('David', 'Wilson', 'david.w@corp.com', 3, 3, 72000.00);
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (4, 'Tableau', 4);
INSERT INTO employee_performance (emp_id, review_date, rating, detailed_review, reviewer_name) VALUES (4, '2024-01-10', 5, 'Great visualizations.', 'Manager Eve');
INSERT INTO project_assignments (emp_id, project_name, start_date, status, project_manager) VALUES (4, 'Market Analysis', '2024-03-01', 'Planned', 'Manager Eve');
UPDATE employees SET middle_name = 'Arthur' WHERE first_name = 'Bob';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Charlie';
UPDATE employees SET middle_name = 'James' WHERE first_name = 'David';
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE emp_id = 2;
UPDATE employees SET emergency_contact = 'Sarah Brown' WHERE emp_id = 3;
UPDATE employees SET emergency_contact = 'Maria Wilson' WHERE emp_id = 4;
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'Unknown';
ALTER TABLE employee_performance ALTER COLUMN reviewer_name SET DEFAULT 'System';
ALTER TABLE project_assignments ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE company_roles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employee_skills ALTER COLUMN proficiency_level SET DEFAULT 1;
INSERT INTO employees (first_name, last_name, email, dept_id, role_id, salary_usd) VALUES ('Eve', 'Green', 'eve.green@corp.com', 3, 1, 105000.00);
UPDATE employees SET middle_name = 'Ann', emergency_contact = 'Paul Green' WHERE first_name = 'Eve';
UPDATE project_assignments SET status = 'Completed' WHERE project_name = 'Internal Audit';
UPDATE employee_skills SET proficiency_level = 5 WHERE skill_name = 'SQL' AND emp_id = 2;
UPDATE company_roles SET access_level = 2 WHERE role_name = 'Intern';
UPDATE departments SET budget_allocation = 350000.00 WHERE dept_name = 'Sales';
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN probation_end DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
UPDATE employees SET active_status = TRUE, employee_type = 'Permanent', remote_worker = FALSE;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 1;
UPDATE project_assignments SET priority_level = 3 WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET priority_level = 2 WHERE project_name = 'Data Pipeline';
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
UPDATE departments SET department_head_id = 1 WHERE dept_name = 'Engineering';
UPDATE departments SET department_head_id = 3 WHERE dept_name = 'HR';
UPDATE departments SET department_head_id = 5 WHERE dept_name = 'Sales';
ALTER TABLE employee_skills ADD COLUMN certification_number VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
UPDATE employee_performance SET self_assessment_score = 5 WHERE emp_id = 1;
UPDATE employee_performance SET self_assessment_score = 4 WHERE emp_id = 2;
UPDATE employee_performance SET self_assessment_score = 4 WHERE emp_id = 3;
UPDATE employee_performance SET self_assessment_score = 5 WHERE emp_id = 4;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
UPDATE employees SET office_seat_number = 'A1' WHERE emp_id = 1;
UPDATE employees SET office_seat_number = 'A2' WHERE emp_id = 2;
UPDATE employees SET office_seat_number = 'B1' WHERE emp_id = 3;
UPDATE employees SET office_seat_number = 'C1' WHERE emp_id = 4;
UPDATE employees SET office_seat_number = 'C2' WHERE emp_id = 5;
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
UPDATE employees SET nationality = 'USA' WHERE emp_id > 0;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15,2);
UPDATE project_assignments SET budget_estimate = 50000.00 WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET budget_estimate = 25000.00 WHERE project_name = 'Data Pipeline';
UPDATE project_assignments SET budget_estimate = 10000.00 WHERE project_name = 'Market Analysis';
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employee_skills ADD COLUMN issuer_name VARCHAR(200);
ALTER TABLE company_roles ADD COLUMN salary_band_min NUMERIC(15,2);
ALTER TABLE company_roles ADD COLUMN salary_band_max NUMERIC(15,2);
UPDATE company_roles SET salary_band_min = 90000.00, salary_band_max = 150000.00 WHERE role_name = 'Manager';
UPDATE company_roles SET salary_band_min = 60000.00, salary_band_max = 100000.00 WHERE role_name = 'Developer';
UPDATE company_roles SET salary_band_min = 50000.00, salary_band_max = 90000.00 WHERE role_name = 'Analyst';
UPDATE company_roles SET salary_band_min = 30000.00, salary_band_max = 50000.00 WHERE role_name = 'Intern';
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER DEFAULT 0;
UPDATE employees SET years_of_experience = 10 WHERE emp_id = 1;
UPDATE employees SET years_of_experience = 5 WHERE emp_id = 2;
UPDATE employees SET years_of_experience = 3 WHERE emp_id = 3;
UPDATE employees SET years_of_experience = 2 WHERE emp_id = 4;
UPDATE employees SET years_of_experience = 15 WHERE emp_id = 5;
ALTER TABLE employees ADD COLUMN educational_background TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE employees ADD COLUMN medical_clearance_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE project_assignments ADD COLUMN stakeholder_name VARCHAR(200);
UPDATE project_assignments SET stakeholder_name = 'Client X' WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET stakeholder_name = 'Internal Dept' WHERE project_name = 'Data Pipeline';
UPDATE project_assignments SET stakeholder_name = 'External Research Firm' WHERE project_name = 'Market Analysis';
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
UPDATE employees SET current_project_count = 1 WHERE emp_id = 1;
UPDATE employees SET current_project_count = 1 WHERE emp_id = 2;
UPDATE employees SET current_project_count = 1 WHERE emp_id = 4;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50) DEFAULT '9-5';
ALTER TABLE employees ADD COLUMN remote_connectivity_test_date DATE;
ALTER TABLE employees ADD COLUMN equipment_assignment_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
UPDATE employees SET emergency_contact_relation = 'Spouse' WHERE emp_id = 1;
UPDATE employees SET emergency_contact_relation = 'Parent' WHERE emp_id = 2;
UPDATE employees SET emergency_contact_relation = 'Friend' WHERE emp_id = 3;
UPDATE employees SET emergency_contact_relation = 'Spouse' WHERE emp_id = 4;
UPDATE employees SET emergency_contact_relation = 'Partner' WHERE emp_id = 5;
ALTER TABLE employee_performance ADD COLUMN career_path_comments TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_score INTEGER DEFAULT 0;
ALTER TABLE employee_performance ADD COLUMN overall_score DECIMAL(5,2);
UPDATE employee_performance SET overall_score = 4.8 WHERE emp_id = 1;
UPDATE employee_performance SET overall_score = 4.2 WHERE emp_id = 2;
UPDATE employee_performance SET overall_score = 4.0 WHERE emp_id = 3;
UPDATE employee_performance SET overall_score = 4.9 WHERE emp_id = 4;
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_profit_center = TRUE WHERE dept_name = 'Engineering';
UPDATE departments SET is_profit_center = FALSE WHERE dept_name = 'HR';
UPDATE departments SET is_profit_center = TRUE WHERE dept_name = 'Sales'