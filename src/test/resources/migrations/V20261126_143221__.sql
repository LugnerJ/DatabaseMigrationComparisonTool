DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(id),
    project_id INTEGER REFERENCES projects(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Paris');

INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Senior Dev');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 90000, 'Lead Arch');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Bob', 'Brown', 'bob.brown@corp.com', '2019-11-05', 70000, 'Analyst');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Alice', 'White', 'alice.white@corp.com', '2022-07-12', 65000, 'Manager');

INSERT INTO projects (title, description, start_date, end_date, priority_level) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (title, description, start_date, end_date, priority_level) VALUES ('Market Research', 'Global trend analysis', '2023-06-01', '2023-12-01', 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, status) VALUES (1, 'Setup AWS', 100, 80, 'Done');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, status) VALUES (1, 'Database Import', 200, 150, 'InProgress');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, status) VALUES (2, 'Data Collection', 50, 45, 'Done');

INSERT INTO project_assignments (employee_id, project_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_in_project) VALUES (2, 1, 'Support');
INSERT INTO project_assignments (employee_id, project_id, role_in_project) VALUES (3, 2, 'Lead');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_role_level INTEGER;
ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN vacation_days INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN years_of_service INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE employee_details ADD COLUMN laptop_serial VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN current_project_count INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN last_assignment_update TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN work_email_alias VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE projects ADD COLUMN creation_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_comment_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN historical_status VARCHAR(50)