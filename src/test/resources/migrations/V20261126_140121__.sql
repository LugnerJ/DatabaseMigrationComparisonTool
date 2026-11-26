DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS department_directory;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS employee_training_data;
DROP TABLE IF EXISTS compensation_history;
DROP TABLE IF EXISTS regional_offices;
DROP TABLE IF EXISTS performance_reviews;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regional_offices (
    office_id INTEGER PRIMARY KEY,
    office_name VARCHAR(100),
    region_code VARCHAR(10),
    manager_name VARCHAR(100),
    contact_email VARCHAR(255),
    established_date DATE,
    is_active BOOLEAN
);

CREATE TABLE department_directory (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    head_of_department VARCHAR(100),
    office_id INTEGER REFERENCES regional_offices(office_id),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255),
    hire_date DATE,
    dept_id INTEGER REFERENCES department_directory(dept_id),
    job_title VARCHAR(100),
    salary_grade INTEGER
);

CREATE TABLE compensation_history (
    comp_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    bonus_amount NUMERIC(15, 2),
    adjustment_date DATE,
    reason VARCHAR(255)
);

CREATE TABLE project_assignments (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE employee_projects (
    link_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_id INTEGER REFERENCES project_assignments(project_id),
    allocation_percentage NUMERIC(5, 2)
);

CREATE TABLE department_budgets (
    budget_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES department_directory(dept_id),
    fiscal_year INTEGER,
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2)
);

CREATE TABLE performance_reviews (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    reviewer_id INTEGER,
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE employee_training_data (
    training_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    course_name VARCHAR(200),
    completion_date DATE,
    score INTEGER
);

CREATE TABLE system_audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    actor_user VARCHAR(100),
    target_table VARCHAR(100),
    timestamp TIMESTAMP,
    affected_record_id INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_assignments(project_id),
    task_description TEXT,
    deadline DATE,
    assigned_to INTEGER REFERENCES employee_records(emp_id),
    priority_level INTEGER
);

GRANT SELECT ON regional_offices TO staff_user;
GRANT SELECT ON department_directory TO staff_user;
GRANT SELECT, INSERT ON employee_projects TO staff_user;
GRANT SELECT ON department_budgets TO analyst_role;
GRANT SELECT, UPDATE ON performance_reviews TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON system_audit_logs TO analyst_role;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN birth_date DATE;
ALTER TABLE employee_records ADD COLUMN active_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN supervisor_id INTEGER;
ALTER TABLE compensation_history ADD COLUMN tax_deduction NUMERIC(15, 2);
ALTER TABLE compensation_history ADD COLUMN currency_code CHAR(3);
ALTER TABLE compensation_history ADD COLUMN bank_account_ref VARCHAR(50);
ALTER TABLE compensation_history ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE compensation_history ADD COLUMN processed_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_location_id INTEGER;
ALTER TABLE department_directory ADD COLUMN secondary_head VARCHAR(100);
ALTER TABLE department_directory ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE department_directory ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE department_directory ADD COLUMN site_capacity INTEGER;
ALTER TABLE department_directory ADD COLUMN primary_contact_number VARCHAR(20);
ALTER TABLE performance_reviews ADD COLUMN reviewer_feedback TEXT;
ALTER TABLE performance_reviews ADD COLUMN next_review_due DATE;
ALTER TABLE performance_reviews ADD COLUMN peer_review_score NUMERIC(3, 1);
ALTER TABLE performance_reviews ADD COLUMN goal_achievement_percentage NUMERIC(5, 2);
ALTER TABLE performance_reviews ADD COLUMN promotion_recommendation BOOLEAN;