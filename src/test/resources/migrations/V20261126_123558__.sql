DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary NUMERIC(12, 2)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    linkedin_url VARCHAR(500),
    github_handle VARCHAR(100),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    status VARCHAR(50)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'London', 2000000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Berlin', 1500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Tokyo', 3000000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'Legal', 'Paris', 1000000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2019-03-22', 2, 80000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (103, 'Charlie', 'Brown', 'charlie.b@company.com', '2021-06-10', 1, 105000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (104, 'Diana', 'Prince', 'diana.p@company.com', '2018-11-05', 4, 90000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (105, 'Edward', 'Norton', 'ed.n@company.com', '2022-02-20', 3, 75000.00);

INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, allocation_percentage, status) VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 100, 'Active');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, allocation_percentage, status) VALUES (2, 103, 'AI Research', '2023-03-01', '2024-03-01', 50, 'Active');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, allocation_percentage, status) VALUES (3, 102, 'Campaign Alpha', '2023-04-15', '2023-09-15', 80, 'Completed');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, allocation_percentage, status) VALUES (4, 104, 'Market Expansion', '2023-05-01', '2024-05-01', 100, 'Active');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, allocation_percentage, status) VALUES (5, 105, 'Internal Audit', '2023-06-01', '2023-08-01', 20, 'Completed');

INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_id) VALUES (1, 101, '2023-01-10', 5, 'Excellent performance on cloud tasks.', 103);
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_id) VALUES (2, 102, '2023-01-12', 4, 'Solid marketing strategies.', 103);
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_id) VALUES (3, 103, '2023-01-15', 5, 'Outstanding leadership.', 101);
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_id) VALUES (4, 104, '2023-01-20', 3, 'Steady performance.', 101);
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_id) VALUES (5, 105, '2023-01-25', 4, 'Very helpful for internal operations.', 103);

INSERT INTO employee_profiles (profile_id, employee_id, bio, linkedin_url, github_handle, emergency_contact_name, emergency_contact_phone) VALUES (1, 101, 'Senior Engineer', 'http://linkedin.com/in/asmith', 'asmith_dev', 'Sarah Smith', '555-0101');
INSERT INTO employee_profiles (profile_id, employee_id, bio, linkedin_url, github_handle, emergency_contact_name, emergency_contact_phone) VALUES (2, 102, 'Marketing Lead', 'http://linkedin.com/in/bjones', 'bjones_mkt', 'Tom Jones', '555-0102');
INSERT INTO employee_profiles (profile_id, employee_id, bio, linkedin_url, github_handle, emergency_contact_name, emergency_contact_phone) VALUES (3, 103, 'Principal Architect', 'http://linkedin.com/in/cbrown', 'cbrown_arch', 'Lucy Brown', '555-0103');
INSERT INTO employee_profiles (profile_id, employee_id, bio, linkedin_url, github_handle, emergency_contact_name, emergency_contact_phone) VALUES (4, 104, 'Sales Manager', 'http://linkedin.com/in/dprince', 'dprince_sales', 'Steve Prince', '555-0104');
INSERT INTO employee_profiles (profile_id, employee_id, bio, linkedin_url, github_handle, emergency_contact_name, emergency_contact_phone) VALUES (5, 105, 'HR Generalist', 'http://linkedin.com/in/enorton', 'enorton_hr', 'Martha Norton', '555-0105');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN physical_access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN software_access_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN testing_phase_date DATE;
ALTER TABLE project_assignments ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN audit_trail_log VARCHAR(500);
ALTER TABLE employee_performance ADD COLUMN goal_alignment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN skill_improvement_area VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN training_recommendation VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility_status BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN compensation_adjustment_pct NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN manager_signature_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employee_performance ADD COLUMN review_stage VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE employee_profiles ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE employee_profiles ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN last_updated_at TIMESTAMP;