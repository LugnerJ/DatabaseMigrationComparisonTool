DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS junior_analyst;
DROP USER IF EXISTS senior_manager;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    priority_level VARCHAR(50),
    status VARCHAR(50)
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER senior_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON project_assignments TO junior_analyst;

GRANT ALL PRIVILEGES ON departments TO senior_manager;
GRANT ALL PRIVILEGES ON employees TO senior_manager;
GRANT ALL PRIVILEGES ON project_assignments TO senior_manager;
GRANT ALL PRIVILEGES ON employee_performance TO senior_manager;
GRANT ALL PRIVILEGES ON audit_logs TO senior_manager;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 5000000, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 2000000, 'London');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'Human Resources', 500000, 'Tokyo');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'Sales', 1500000, 'Paris');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (5, 'Research', 3000000, 'Berlin');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 2, 75000, 'Marketing Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2019-06-10', 1, 105000, 'Architect');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (104, 'Diana', 'Prince', 'diana.p@corp.com', '2022-09-01', 3, 65000, 'HR Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (105, 'Edward', 'Norton', 'edward.n@corp.com', '2018-11-11', 5, 120000, 'Lead Researcher');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_level, status) VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 2000, 'High', 'In Progress');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_level, status) VALUES (2, 103, 'Architecture Audit', '2023-02-01', '2023-06-01', 500, 'Medium', 'Completed');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_level, status) VALUES (3, 105, 'AI Research', '2023-01-01', '2024-12-31', 4000, 'Critical', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_level, status) VALUES (4, 102, 'Campaign Alpha', '2023-04-01', '2023-09-01', 800, 'Low', 'Planned');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_level, status) VALUES (5, 104, 'Employee Engagement', '2023-05-01', '2023-11-01', 300, 'Medium', 'Active');

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (1, 101, '2023-12-15', 5, 'Exceptional technical leadership.', 103);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (2, 102, '2023-12-20', 4, 'Solid contributions to marketing.', 104);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (3, 103, '2023-12-22', 5, 'Highly reliable and knowledgeable.', 101);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (4, 104, '2023-12-22', 4, 'Great initiative on internal communications.', 102);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (5, 105, '2023-12-28', 5, 'Groundbreaking research work.', 101);

INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 101, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 102, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 103, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 104, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 105, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN clearance_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN laptop_assigned_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN fitness_club_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN probation_period_end DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN project_lead_count INTEGER;
ALTER TABLE departments ADD COLUMN active_project_count INTEGER;
ALTER TABLE departments ADD COLUMN resource_allocation_ratio NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN facility_energy_rating INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_goals_status TEXT;
ALTER TABLE departments ADD COLUMN regional_compliance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN renovation_date DATE;
ALTER TABLE departments ADD COLUMN security_protocol_version VARCHAR(10);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN backup_site_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN network_bandwidth_gbps INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_check_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_frequency VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_contractor_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN reception_desk_contact VARCHAR(100)