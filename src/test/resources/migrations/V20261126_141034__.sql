DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS dev_team_lead;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE NOT NULL,
    founded_date DATE,
    industry VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    headquarters_address TEXT,
    contact_email VARCHAR(255),
    annual_revenue NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    floor_number INTEGER,
    room_count INTEGER,
    capacity INTEGER,
    is_remote_hub BOOLEAN DEFAULT FALSE,
    zone_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    cost_center_code VARCHAR(50),
    manager_name VARCHAR(200),
    extension_number VARCHAR(20),
    operational_status VARCHAR(50),
    floor_assignment INTEGER,
    priority_level INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    date_of_birth DATE,
    job_title VARCHAR(100),
    employment_type VARCHAR(50),
    base_salary INTEGER,
    is_full_time BOOLEAN,
    clearance_level INTEGER,
    emergency_contact_phone VARCHAR(50),
    status_notes TEXT
);

CREATE TABLE salary_history (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    previous_salary INTEGER,
    new_salary INTEGER,
    change_date DATE,
    reason_for_change VARCHAR(255),
    approved_by VARCHAR(100),
    effective_date DATE,
    bonus_amount INTEGER,
    tax_deduction_amount INTEGER
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    reviewer_name VARCHAR(200),
    score_numerical INTEGER,
    technical_rating INTEGER,
    leadership_rating INTEGER,
    communication_rating INTEGER,
    overall_feedback TEXT,
    is_completed BOOLEAN,
    next_review_planned_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    actual_end_date DATE,
    role_on_project VARCHAR(100),
    is_billable BOOLEAN,
    hours_allocated_per_week INTEGER,
    project_phase VARCHAR(50)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON office_locations TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON salary_history TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT ON project_assignments TO hr_manager;

GRANT SELECT ON companies TO dev_team_lead;
GRANT SELECT ON departments TO dev_team_lead;
GRANT SELECT ON employees TO dev_team_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_team_lead;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN mandatory_training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN software_stack_overview TEXT;
ALTER TABLE departments ADD COLUMN server_cluster_assignment VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_security_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN global_reporting_manager VARCHAR(200);
ALTER TABLE departments ADD COLUMN annual_inventory_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN compliance_audit_date DATE;

INSERT INTO companies (name, registration_number, industry) VALUES ('Global Tech Solutions', 'GTS-998877', 'Information Technology');
INSERT INTO departments (company_id, name, budget, cost_center_code) VALUES (1, 'Engineering', 5000000.00, 'CC-ENG-01');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Jane', 'Doe', 'jane.doe@gts.com');
INSERT INTO salary_history (employee_id, new_salary, change_date) VALUES (1, 95000, '2023-01-01');
INSERT INTO employee_performance (employee_id, review_date, score_numerical) VALUES (1, '2023-12-15', 9);
INSERT INTO project_assignments (employee_id, project_name, role_on_project) VALUES (1, 'Cloud Migration', 'Lead Developer');
INSERT INTO office_locations (company_id, city, country) VALUES (1, 'New York', 'USA');
INSERT INTO companies (name, registration_number, industry) VALUES ('Innovate Logistics', 'IL-112233', 'Transport');
INSERT INTO departments (company_id, name, budget, cost_center_code) VALUES (2, 'Fleet Ops', 2500000.00, 'CC-FLT-02');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'John', 'Smith', 'john.smith@innovate.com');
INSERT INTO salary_history (employee_id, new_salary, change_date) VALUES (2, 75000, '2023-06-01');
INSERT INTO employee_performance (employee_id, review_date, score_numerical) VALUES (2, '2023-11-20', 8);
INSERT INTO project_assignments (employee_id, project_name, role_on_project) VALUES (2, 'Route Optimization', 'Logistics Coordinator');
INSERT INTO office_locations (company_id, city, country) VALUES (2, 'London', 'UK');