DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_directory;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_directory (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    head_of_dept VARCHAR(255),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10),
    contact_email VARCHAR(255)
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    hire_date DATE,
    salary_level INTEGER,
    dept_ref INTEGER REFERENCES department_directory(dept_id),
    ssn_last_four CHAR(4),
    job_title VARCHAR(100),
    emergency_contact VARCHAR(255)
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept INTEGER REFERENCES department_directory(dept_id),
    project_lead VARCHAR(100),
    description TEXT,
    budget_cap NUMERIC(15, 2),
    tags TEXT
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_ref INTEGER REFERENCES project_metadata(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    completion_status BOOLEAN DEFAULT FALSE,
    notes TEXT,
    review_cycle_days INTEGER,
    compliance_required BOOLEAN,
    approval_signer VARCHAR(100)
);

CREATE TABLE task_details (
    task_id INTEGER PRIMARY KEY,
    milestone_ref INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    estimated_hours INTEGER,
    difficulty_rank INTEGER,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER
);

CREATE TABLE employee_tasks (
    assignment_id INTEGER PRIMARY KEY,
    task_ref INTEGER REFERENCES task_details(task_id),
    emp_ref INTEGER REFERENCES employee_records(emp_id),
    assigned_on DATE,
    due_date DATE,
    completion_date DATE,
    hours_logged INTEGER,
    performance_rating INTEGER,
    feedback_notes TEXT
);

CREATE TABLE project_assignments (
    link_id INTEGER PRIMARY KEY,
    project_ref INTEGER REFERENCES project_metadata(project_id),
    emp_ref INTEGER REFERENCES employee_records(emp_id),
    role_description VARCHAR(255),
    allocation_percentage NUMERIC(5, 2),
    start_participation DATE,
    end_participation DATE,
    is_primary_lead BOOLEAN,
    clearance_level VARCHAR(50)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON department_directory TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE department_directory ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE department_directory ADD COLUMN audit_stamp TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN internal_category VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE task_details ADD COLUMN automated_retry_count INTEGER;
ALTER TABLE task_details ADD COLUMN execution_priority VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN overtime_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN shift_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_manager VARCHAR(100);

INSERT INTO department_directory (dept_id, dept_name, office_location, budget_allocation, head_of_dept, established_date, is_active, internal_code, contact_email) VALUES (1, 'R&D', 'Building A', 500000.00, 'Dr. Smith', '2020-01-01', TRUE, 'RD-001', 'rd@company.com');
INSERT INTO department_directory (dept_id, dept_name, office_location, budget_allocation, head_of_dept, established_date, is_active, internal_code, contact_email) VALUES (2, 'Sales', 'Building B', 300000.00, 'Mrs. Jones', '2020-02-01', TRUE, 'SL-002', 'sales@company.com');
INSERT INTO department_directory (dept_id, dept_name, office_location, budget_allocation, head_of_dept, established_date, is_active, internal_code, contact_email) VALUES (3, 'HR', 'Building C', 100000.00, 'Mr. Brown', '2020-03-01', TRUE, 'HR-003', 'hr@company.com');
INSERT INTO department_directory (dept_id, dept_name, office_location, budget_allocation, head_of_dept, established_date, is_active, internal_code, contact_email) VALUES (4, 'IT', 'Building D', 400000.00, 'Ms. White', '2020-04-01', TRUE, 'IT-004', 'it@company.com');
INSERT INTO department_directory (dept_id, dept_name, office_location, budget_allocation, head_of_dept, established_date, is_active, internal_code, contact_email) VALUES (5, 'Legal', 'Building E', 200000.00, 'Mr. Black', '2020-05-01', TRUE, 'LG-005', 'legal@company.com');

INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, salary_level, dept_ref, ssn_last_four, job_title, emergency_contact) VALUES (101, 'Alice', 'Wonder', 'alice@company.com', '2021-01-01', 5, 1, '1234', 'Developer', 'Bob');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, salary_level, dept_ref, ssn_last_four, job_title, emergency_contact) VALUES (102, 'Charlie', 'Brown', 'charlie@company.com', '2021-02-01', 4, 2, '5678', 'Manager', 'Dave');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, salary_level, dept_ref, ssn_last_four, job_title, emergency_contact) VALUES (103, 'Eve', 'Smith', 'eve@company.com', '2021-03-01', 3, 3, '9012', 'Recruiter', 'Frank');

INSERT INTO project_metadata (project_id, project_name, start_date, end_date, priority_level, assigned_dept, project_lead, description, budget_cap, tags) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 4, 'Alice Wonder', 'Move infrastructure to cloud', 100000.00, 'cloud,infra');
INSERT INTO project_metadata (project_id, project_name, start_date, end_date, priority_level, assigned_dept, project_lead, description, budget_cap, tags) VALUES (502, 'New CRM', '2023-06-01', '2024-06-01', 2, 2, 'Charlie Brown', 'Upgrade CRM software', 50000.00, 'crm,sales');

INSERT INTO project_milestones (milestone_id, project_ref, milestone_name, target_date, completion_status, notes, review_cycle_days, compliance_required, approval_signer) VALUES (901, 501, 'Phase 1 Planning', '2023-03-01', TRUE, 'Baseline set', 30, TRUE, 'Ms. White');
INSERT INTO project_milestones (milestone_id, project_ref, milestone_name, target_date, completion_status, notes, review_cycle_days, compliance_required, approval_signer) VALUES (902, 501, 'Phase 2 Testing', '2023-09-01', FALSE, 'Pending', 30, TRUE, 'Ms. White');

INSERT INTO task_details (task_id, milestone_ref, task_description, estimated_hours, difficulty_rank, created_at, updated_at, is_locked, dependency_task_id) VALUES (701, 901, 'Review cloud providers', 40, 3, '2023-01-10 10:00:00', '2023-01-10 10:00:00', FALSE, NULL);
INSERT INTO task_details (task_id, milestone_ref, task_description, estimated_hours, difficulty_rank, created_at, updated_at, is_locked, dependency_task_id) VALUES (702, 901, 'Draft budget request', 20, 2, '2023-01-15 10:00:00', '2023-01-15 10:00:00', FALSE, 701);

INSERT INTO employee_tasks (assignment_id, task_ref, emp_ref, assigned_on, due_date, completion_date, hours_logged, performance_rating, feedback_notes) VALUES (801, 701, 101, '2023-01-11', '2023-02-01', '2023-01-30', 40, 5, 'Excellent');
INSERT INTO employee_tasks (assignment_id, task_ref, emp_ref, assigned_on, due_date, completion_date, hours_logged, performance_rating, feedback_notes) VALUES (802, 702, 101, '2023-01-16', '2023-02-15', NULL, 10, NULL, 'In progress');

INSERT INTO project_assignments (link_id, project_ref, emp_ref, role_description, allocation_percentage, start_participation, end_participation, is_primary_lead, clearance_level) VALUES (601, 501, 101, 'Technical Lead', 100.00, '2023-01-01', '2023-12-31', TRUE, 'Top Secret');
INSERT INTO project_assignments (link_id, project_ref, emp_ref, role_description, allocation_percentage, start_participation, end_participation, is_primary_lead, clearance_level) VALUES (602, 502, 102, 'Sales Manager', 50.00, '2023-06-01', '2024-06-01', TRUE, 'General');