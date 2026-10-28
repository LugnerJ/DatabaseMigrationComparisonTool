DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS project_viewer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;

GRANT SELECT ON TABLE departments TO project_viewer_user;
GRANT SELECT ON TABLE employees TO project_viewer_user;
GRANT SELECT ON TABLE projects TO project_viewer_user;
GRANT SELECT ON TABLE project_members TO project_viewer_user;
GRANT SELECT ON TABLE project_tasks TO project_viewer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1);
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (5001, 'Infrastructure Setup', 1, 102, '2023-06-01 12:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (5001, 'Data Migration', 2, 102, '2023-09-01 12:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (5001, 'Testing', 3, 101, '2023-11-01 12:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);

INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2022-05-10', 70000, 3);
INSERT INTO projects VALUES (5002, 'Talent Acquisition', '2023-02-01', '2023-08-01', 'Planned', 103);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (5002, 103, 'Lead Recruiter');

ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Infrastructure Setup';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Data Migration';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Testing';

INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@corp.com', '2022-06-01', 75000, 2);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (5001, 104, 'System Analyst');

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'charlie.green@corp.com', '2022-07-01', 65000, 4);

ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
UPDATE projects SET total_budget = 100000.00 WHERE project_id = 5001;
UPDATE projects SET total_budget = 50000.00 WHERE project_id = 5002;

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, estimated_hours) VALUES (5002, 'Resume Review', 1, 103, '2023-03-01 09:00:00', 10);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, estimated_hours) VALUES (5002, 'Interview Scheduling', 2, 103, '2023-04-01 09:00:00', 15);

ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);

UPDATE employees SET city = 'New York' WHERE emp_id = 101;
UPDATE employees SET city = 'New York' WHERE emp_id = 102;
UPDATE employees SET city = 'San Francisco' WHERE emp_id = 103;
UPDATE employees SET city = 'San Francisco' WHERE emp_id = 104;
UPDATE employees SET city = 'Chicago' WHERE emp_id = 105;

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
UPDATE projects SET internal_code = 'CM-2023-001' WHERE project_id = 5001;
UPDATE projects SET internal_code = 'HR-2023-002' WHERE project_id = 5002;

INSERT INTO projects VALUES (5003, 'Market Expansion', '2023-09-01', '2024-03-01', 'Not Started', 104);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (5003, 105, 'Sales Lead');

ALTER TABLE project_members ADD COLUMN join_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN withdrawal_date DATE;

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, estimated_hours) VALUES (5003, 'Market Research', 1, 105, '2023-10-01 17:00:00', 50);

ALTER TABLE employees ADD COLUMN last_review_date DATE;
UPDATE employees SET last_review_date = '2023-01-01' WHERE emp_id = 101;
UPDATE employees SET last_review_date = '2023-02-01' WHERE emp_id = 102;

ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
UPDATE departments SET manager_name = 'Alice Brown' WHERE dept_id = 3;
UPDATE departments SET manager_name = 'John Doe' WHERE dept_id = 1;

ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
UPDATE project_tasks SET difficulty_score = 5 WHERE task_name = 'Infrastructure Setup';
UPDATE project_tasks SET difficulty_score = 8 WHERE task_name = 'Data Migration';

ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
UPDATE projects SET priority_rank = 1 WHERE project_id = 5001;
UPDATE projects SET priority_rank = 2 WHERE project_id = 5002;
UPDATE projects SET priority_rank = 3 WHERE project_id = 5003;

ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
UPDATE employees SET is_remote = TRUE WHERE emp_id = 101;

INSERT INTO project_members (project_id, emp_id, role_description) VALUES (5001, 102, 'Lead Engineer');

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
UPDATE departments SET parent_dept_id = 1 WHERE dept_id = 2;

ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET confidential = TRUE WHERE project_id = 5001;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE emp_id = 101;

ALTER TABLE project_tasks ADD COLUMN notes TEXT;
UPDATE project_tasks SET notes = 'Requires high clearance' WHERE task_name = 'Infrastructure Setup';

INSERT INTO employees VALUES (106, 'David', 'Miller', 'david.miller@corp.com', '2023-08-01', 55000, 2);

ALTER TABLE project_tasks ADD COLUMN is_overdue BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_overdue = FALSE WHERE task_id > 0;

ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
UPDATE projects SET target_market = 'Enterprise' WHERE project_id = 5001;

ALTER TABLE departments ADD COLUMN floor_number INTEGER;
UPDATE departments SET floor_number = 1 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Developer' WHERE emp_id = 102;

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
UPDATE projects SET risk_level = 'Low' WHERE project_id = 5002;

ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
UPDATE project_members SET supervisor_id = 101 WHERE project_id = 5001;

ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
UPDATE project_tasks SET milestone_name = 'Alpha' WHERE task_name = 'Infrastructure Setup';

ALTER TABLE employees ADD COLUMN access_code VARCHAR(20);
UPDATE employees SET access_code = 'SEC-001' WHERE emp_id = 101;

ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
UPDATE departments SET office_code = 'HQ-A' WHERE dept_id = 1;

ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
UPDATE projects SET documentation_url = 'https://wiki.corp.com/projects/5001' WHERE project_id = 5001;

ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
UPDATE project_tasks SET completion_percentage = 100 WHERE task_name = 'Infrastructure Setup';

ALTER TABLE employees ADD COLUMN badge_number INTEGER;
UPDATE employees SET badge_number = 9901 WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN audit_flag BOOLEAN DEFAULT FALSE;
UPDATE projects SET audit_flag = TRUE WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
UPDATE project_members SET certification_level = 'Expert' WHERE emp_id = 101;

ALTER TABLE project_tasks ADD COLUMN attachment_exists BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET attachment_exists = TRUE WHERE task_name = 'Data Migration';

ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
UPDATE departments SET cost_center = 'CC-100' WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
UPDATE employees SET contract_type = 'Full-Time' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
UPDATE projects SET archived = FALSE WHERE project_id > 0;

ALTER TABLE project_members ADD COLUMN primary_role BOOLEAN DEFAULT TRUE;
UPDATE project_members SET primary_role = TRUE WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN time_spent INTEGER;
UPDATE project_tasks SET time_spent = 40 WHERE task_name = 'Infrastructure Setup';

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America' WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
UPDATE employees SET bonus_percentage = 10.00 WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
UPDATE projects SET phase = 'Development' WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
UPDATE project_members SET project_role_id = 1 WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(20);
UPDATE project_tasks SET version_tag = 'v1.0' WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
UPDATE departments SET is_internal = TRUE WHERE dept_id > 0;

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
UPDATE employees SET secondary_email = 'john.doe.personal@gmail.com' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
UPDATE projects SET budget_currency = 'USD' WHERE project_id > 0;

ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;
UPDATE project_members SET active = TRUE WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
UPDATE project_tasks SET tags = 'cloud, infra' WHERE task_name = 'Infrastructure Setup';

ALTER TABLE departments ADD COLUMN open_positions INTEGER;
UPDATE departments SET open_positions = 2 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
UPDATE employees SET preferred_language = 'English' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
UPDATE projects SET owner_id = 101 WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
UPDATE project_members SET hours_per_week = 40 WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
UPDATE project_tasks SET dependency_task_id = 1 WHERE task_id = 2;

ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15, 2);
UPDATE departments SET revenue_contribution = 1000000.00 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
UPDATE employees SET has_parking_permit = TRUE WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN steering_committee_contact VARCHAR(255);
UPDATE projects SET steering_committee_contact = 'exec@corp.com' WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE project_members SET is_lead = TRUE WHERE emp_id = 101;

ALTER TABLE project_tasks ADD COLUMN priority_score_calculated INTEGER;
UPDATE project_tasks SET priority_score_calculated = 10 WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN is_headquarters BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_headquarters = TRUE WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN skill_set TEXT;
UPDATE employees SET skill_set = 'SQL, Postgres, Python' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN template_id INTEGER;
UPDATE projects SET template_id = 100 WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
UPDATE project_members SET performance_rating = 5 WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET quality_assurance_passed = TRUE WHERE task_name = 'Infrastructure Setup';

ALTER TABLE departments ADD COLUMN last_audit_date DATE;
UPDATE departments SET last_audit_date = '2023-01-01' WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
UPDATE employees SET emergency_phone = '555-0101' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
UPDATE projects SET sponsor_id = 101 WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN remarks TEXT;
UPDATE project_members SET remarks = 'Excellent work' WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET verification_required = TRUE WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
UPDATE departments SET head_of_dept = 101 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
UPDATE employees SET office_desk_number = 'A101' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN creation_reason TEXT;
UPDATE projects SET creation_reason = 'Business Growth' WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
UPDATE project_members SET shift_pattern = 'Standard' WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN status_updates TEXT;
UPDATE project_tasks SET status_updates = 'On schedule' WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(20);
UPDATE departments SET public_contact_number = '555-9999' WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
UPDATE employees SET is_manager = TRUE WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
UPDATE projects SET legacy_system_id = 99 WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
UPDATE project_members SET internal_rank = 1 WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
UPDATE project_tasks SET complexity_level = 'High' WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN floor_space_sqft INTEGER;
UPDATE departments SET floor_space_sqft = 5000 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
UPDATE employees SET profile_picture_url = 'https://profile.corp.com/emp101.jpg' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
UPDATE projects SET priority_override = FALSE WHERE project_id > 0;

ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
UPDATE project_members SET vacation_balance = 20 WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN blocked_by_id INTEGER;
UPDATE project_tasks SET blocked_by_id = NULL WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
UPDATE departments SET climate_control_zone = 'A1' WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
UPDATE employees SET disciplinary_record = 'None' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
UPDATE projects SET data_classification_level = 'Confidential' WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN training_hours_completed INTEGER;
UPDATE project_members SET training_hours_completed = 40 WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
UPDATE project_tasks SET sprint_id = 10 WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN waste_disposal_bin_id INTEGER;
UPDATE departments SET waste_disposal_bin_id = 123 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
UPDATE employees SET locker_id = 'L-01' WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN last_sync_date TIMESTAMP;
UPDATE projects SET last_sync_date = CURRENT_TIMESTAMP WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN work_from_home_allowance BOOLEAN DEFAULT TRUE;
UPDATE project_members SET work_from_home_allowance = TRUE WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
UPDATE project_tasks SET task_type = 'Feature' WHERE task_id > 0;

ALTER TABLE departments ADD COLUMN parking_priority_level INTEGER;
UPDATE departments SET parking_priority_level = 1 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
UPDATE employees SET shoe_size = 10 WHERE emp_id = 101;

ALTER TABLE projects ADD COLUMN is_sponsored BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_sponsored = TRUE WHERE project_id = 5001;

ALTER TABLE project_members ADD COLUMN last_project_assignment_date DATE;
UPDATE project_members SET last_project_assignment_date = '2023-01-01' WHERE member_id > 0;

ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_milestone = TRUE WHERE task_name = 'Infrastructure Setup'