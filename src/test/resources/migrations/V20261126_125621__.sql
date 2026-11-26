DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_rating SMALLINT,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    office_cubicle VARCHAR(20)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    priority SMALLINT,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    assigned_by VARCHAR(100),
    estimated_hours INTEGER,
    complexity_level VARCHAR(20),
    notes TEXT,
    is_flagged BOOLEAN DEFAULT FALSE,
    audit_log TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    assignment_date DATE,
    role_description TEXT,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50),
    access_level VARCHAR(20),
    reporting_to VARCHAR(100),
    last_review_date DATE,
    feedback TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 200000.00, 'Building B', 'SLS-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 150000.00, 'Building C', 'HR-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 300000.00, 'Building D', 'MKT-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Operations', 400000.00, 'Building A', 'OPS-01');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Johnson', 'bob.j@company.com', 60000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'Williams', 'alice.w@company.com', 55000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Brown', 'charlie.b@company.com', 70000);

INSERT INTO tasks (title, priority, status, estimated_hours) VALUES ('System Migration', 1, 'In Progress', 40);
INSERT INTO tasks (title, priority, status, estimated_hours) VALUES ('Q3 Report', 2, 'Pending', 20);
INSERT INTO tasks (title, priority, status, estimated_hours) VALUES ('Client Meeting', 3, 'Scheduled', 5);
INSERT INTO tasks (title, priority, status, estimated_hours) VALUES ('Recruitment Drive', 2, 'In Progress', 30);
INSERT INTO tasks (title, priority, status, estimated_hours) VALUES ('Brand Refresh', 1, 'Planning', 100);

INSERT INTO project_assignments (employee_id, task_id, assignment_date, allocation_percentage) VALUES (1, 1, '2023-10-01', 100);
INSERT INTO project_assignments (employee_id, task_id, assignment_date, allocation_percentage) VALUES (2, 1, '2023-10-01', 50);
INSERT INTO project_assignments (employee_id, task_id, assignment_date, allocation_percentage) VALUES (3, 2, '2023-10-05', 100);
INSERT INTO project_assignments (employee_id, task_id, assignment_date, allocation_percentage) VALUES (4, 4, '2023-10-10', 80);
INSERT INTO project_assignments (employee_id, task_id, assignment_date, allocation_percentage) VALUES (5, 5, '2023-10-15', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_due DATE;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE tasks ADD COLUMN urgency_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_logged_total INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE departments ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE tasks ADD COLUMN error_threshold INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_request_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN dependencies_resolved BOOLEAN;