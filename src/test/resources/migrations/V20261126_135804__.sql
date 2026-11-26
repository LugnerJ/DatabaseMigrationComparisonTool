DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    role_description TEXT,
    allocation_percentage REAL,
    start_date DATE,
    end_date DATE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building E', 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, '2019-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, '2021-06-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Bob', 'Davis', 'bob.davis@corp.com', 68000, '2022-11-05', 3);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Charlie', 'Wilson', 'charlie.wilson@corp.com', 72000, '2020-09-12', 4);

INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Setup Server', 'Configure production server', 1, 1);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Code Review', 'Review PRs for Q1', 2, 2);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Ad Campaign', 'Design marketing materials', 3, 3);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Client Meeting', 'Prepare pitch deck', 1, 4);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Policy Update', 'Update employee handbook', 4, 5);

INSERT INTO project_assignments (employee_id, project_name, role_description, allocation_percentage) VALUES (1, 'Alpha', 'Lead Developer', 100.0);
INSERT INTO project_assignments (employee_id, project_name, role_description, allocation_percentage) VALUES (2, 'Alpha', 'Technical Lead', 80.0);
INSERT INTO project_assignments (employee_id, project_name, role_description, allocation_percentage) VALUES (3, 'Beta', 'Creative Director', 50.0);
INSERT INTO project_assignments (employee_id, project_name, role_description, allocation_percentage) VALUES (4, 'Gamma', 'Account Manager', 100.0);
INSERT INTO project_assignments (employee_id, project_name, role_description, allocation_percentage) VALUES (5, 'Delta', 'HR Specialist', 60.0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE tasks ADD COLUMN actual_hours REAL;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(20);

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', office_room = '201' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104', office_room = '202' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105', office_room = '301' WHERE employee_id = 5;

UPDATE tasks SET estimated_hours = 20.0, actual_hours = 18.5 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 10.0, actual_hours = 12.0 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 40.0, actual_hours = 35.0 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 5.0, actual_hours = 4.5 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 15.0, actual_hours = 15.0 WHERE task_id = 5;

UPDATE project_assignments SET phase_name = 'Planning', budget_code = 'A100' WHERE assignment_id = 1;
UPDATE project_assignments SET phase_name = 'Execution', budget_code = 'A100' WHERE assignment_id = 2;
UPDATE project_assignments SET phase_name = 'Design', budget_code = 'B200' WHERE assignment_id = 3;
UPDATE project_assignments SET phase_name = 'Sales', budget_code = 'G300' WHERE assignment_id = 4;
UPDATE project_assignments SET phase_name = 'Audit', budget_code = 'D400' WHERE assignment_id = 5;

ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;

UPDATE departments SET floor_number = 1 WHERE department_id = 1;
UPDATE departments SET floor_number = 2 WHERE department_id = 2;
UPDATE departments SET floor_number = 2 WHERE department_id = 3;
UPDATE departments SET floor_number = 3 WHERE department_id = 4;
UPDATE departments SET floor_number = 3 WHERE department_id = 5;

ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;

UPDATE employees SET remote_work_eligibility = TRUE WHERE employee_id IN (1, 2);
UPDATE employees SET remote_work_eligibility = FALSE WHERE employee_id IN (3, 4, 5);

ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP;

UPDATE departments SET operational_hours = '09:00-17:00' WHERE department_id = 1;
UPDATE departments SET operational_hours = '08:00-18:00' WHERE department_id = 2;
UPDATE departments SET operational_hours = '09:00-18:00' WHERE department_id = 3;
UPDATE departments SET operational_hours = '09:00-17:00' WHERE department_id = 4;
UPDATE departments SET operational_hours = '08:30-17:30' WHERE department_id = 5;

ALTER TABLE tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN;

UPDATE tasks SET client_visible = TRUE WHERE task_id = 4;
UPDATE tasks SET approval_required = TRUE WHERE task_id = 1;

ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_bracket_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN recurring BOOLEAN;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);

ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;

UPDATE employees SET years_of_service = 4 WHERE employee_id = 1;
UPDATE employees SET years_of_service = 5 WHERE employee_id = 2;
UPDATE employees SET years_of_service = 3 WHERE employee_id = 3;
UPDATE employees SET years_of_service = 2 WHERE employee_id = 4;
UPDATE employees SET years_of_service = 4 WHERE employee_id = 5;

ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN department_transfer_date DATE;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;

UPDATE departments SET is_active = TRUE;
UPDATE tasks SET is_urgent = TRUE WHERE priority = 1;

ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN base_compensation_currency VARCHAR(5);

UPDATE employees SET base_compensation_currency = 'USD';
UPDATE project_assignments SET risk_rating = 1;
UPDATE tasks SET complexity_level = 'Medium';

ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN effort_estimate_units VARCHAR(10);

ALTER TABLE project_assignments ADD COLUMN vendor_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_spent_summary REAL;
ALTER TABLE departments ADD COLUMN primary_email_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN status_history_log TEXT;

UPDATE employees SET security_clearance_level = 1;
UPDATE tasks SET effort_estimate_units = 'Hours';

ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN invoice_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;

UPDATE tasks SET verification_status = 'Pending';

ALTER TABLE project_assignments ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN archival_date DATE;

ALTER TABLE tasks ADD COLUMN delivery_channel VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN penalty_clause_details TEXT;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE tasks ADD COLUMN priority_score INTEGER;

UPDATE tasks SET priority_score = 100 WHERE priority = 1;
UPDATE tasks SET priority_score = 50 WHERE priority = 2;
UPDATE tasks SET priority_score = 25 WHERE priority = 3;
UPDATE tasks SET priority_score = 10 WHERE priority = 4;

ALTER TABLE project_assignments ADD COLUMN total_budget_allocated NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_id INTEGER;

UPDATE employees SET performance_rating = 5;
UPDATE departments SET capacity_limit = 100;

ALTER TABLE tasks ADD COLUMN is_locked BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN review_deadline DATE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_comment_date TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN notification_preference VARCHAR(20);

UPDATE departments SET fiscal_year_start_month = 1;
UPDATE tasks SET visibility_setting = 'Public';

ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN objective_summary TEXT;
ALTER TABLE departments ADD COLUMN security_group_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set_tags TEXT;
ALTER TABLE tasks ADD COLUMN reference_url TEXT;

ALTER TABLE project_assignments ADD COLUMN internal_cost_rate NUMERIC(10,2);
ALTER TABLE tasks ADD COLUMN required_equipment_ids TEXT;
ALTER TABLE departments ADD COLUMN primary_service_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;

UPDATE employees SET job_title = 'Standard Staff';
UPDATE tasks SET feedback_score = 0;