DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_branches;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_app_user;
DROP USER IF EXISTS read_only_app_user;

CREATE USER manager_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE department_branches (
    branch_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    branch_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact VARCHAR(255)
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    score INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    role_description TEXT,
    start_date DATE,
    end_date DATE
);

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'US-WEST', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'Marketing', 'US-EAST', 2500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2);
INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code, emergency_contact) VALUES (1, 101, '123 Tech Lane', 'San Francisco', '94105', 'Jane Doe');
INSERT INTO employee_performance (perf_id, emp_id, review_date, score, comments) VALUES (1, 101, '2023-12-01', 95, 'Excellent performance');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, role_description, start_date) VALUES (1, 101, 'Cloud Migration', 'Lead Architect', '2023-01-01');

ALTER TABLE departments OWNER TO manager_app_user;
ALTER TABLE employees OWNER TO manager_app_user;
ALTER TABLE department_branches OWNER TO manager_app_user;
ALTER TABLE employee_details OWNER TO manager_app_user;
ALTER TABLE employee_performance OWNER TO manager_app_user;
ALTER TABLE project_assignments OWNER TO manager_app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_branches TO manager_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO manager_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_alignment_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN professional_development_notes TEXT;
ALTER TABLE department_branches ADD COLUMN square_footage INTEGER;
ALTER TABLE department_branches ADD COLUMN lease_expiration DATE;
ALTER TABLE department_branches ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE department_branches ADD COLUMN security_level INTEGER;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(200);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(200);
ALTER TABLE project_assignments ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE employee_performance ALTER COLUMN comments TYPE VARCHAR(2000);
ALTER TABLE department_branches ALTER COLUMN branch_name TYPE VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN iso_country_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN tool_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN repo_url VARCHAR(1000);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN skill_gap_analysis TEXT;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_readiness_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE department_branches ADD COLUMN access_code VARCHAR(100);
ALTER TABLE department_branches ADD COLUMN parking_spaces_count INTEGER;
ALTER TABLE department_branches ADD COLUMN internet_provider VARCHAR(200);
ALTER TABLE department_branches ADD COLUMN has_cafeteria BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN children_count INTEGER;
ALTER TABLE employee_details ADD COLUMN primary_language VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN secondary_language VARCHAR(100);