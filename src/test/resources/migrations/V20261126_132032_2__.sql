DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    status TEXT,
    description TEXT
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Active');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, description) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress', 'Migrating all services to cloud infrastructure');
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed) VALUES (1, 'Phase 1 Audit', '2023-09-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed) VALUES (1, 'Data Migration', '2024-01-15', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Lead Developer', 40);
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN phone_number TEXT;
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO departments (name, office_location, budget, internal_code, is_active) VALUES ('HR', 'Building C', 100000.00, 'HR-001', TRUE);
INSERT INTO departments (name, office_location, budget, internal_code, is_active) VALUES ('Sales', 'Building D', 300000.00, 'SL-002', TRUE);
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, '2022-05-10', 70000, 'Active', '555-0101');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Bob', 'Davis', 'bob.d@corp.com', 3, '2022-07-01', 65000, 'Active', '555-0102');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, description, priority_level) VALUES ('Market Outreach', '2023-08-01', '2024-08-01', 2, 'Planning', 'Launch new marketing campaign', 2);
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed, progress_percentage) VALUES (2, 'Market Research', '2023-10-01', TRUE, 100);
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed, progress_percentage) VALUES (2, 'Campaign Launch', '2024-05-01', FALSE, 25);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (2, 3, 'Coordinator', 20, 'Part-time support');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (2, 4, 'Analyst', 15, 'Support role');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Charlie', 'Wilson', 'charlie.w@corp.com', 1, '2023-01-10', 88000, 'Active', '555-0103');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Dana', 'Miller', 'dana.m@corp.com', 2, '2023-02-15', 72000, 'Active', '555-0104');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Eve', 'Moore', 'eve.m@corp.com', 4, '2023-03-20', 68000, 'Active', '555-0105');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Frank', 'Taylor', 'frank.t@corp.com', 3, '2023-04-05', 75000, 'Active', '555-0106');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Grace', 'Anderson', 'grace.a@corp.com', 1, '2023-05-12', 95000, 'Active', '555-0107');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Hank', 'Thomas', 'hank.t@corp.com', 2, '2023-06-18', 69000, 'Active', '555-0108');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Ivy', 'Jackson', 'ivy.j@corp.com', 4, '2023-07-25', 71000, 'Active', '555-0109');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Jack', 'White', 'jack.w@corp.com', 3, '2023-08-30', 73000, 'Active', '555-0110');
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed, progress_percentage) VALUES (1, 'Final Review', '2024-05-30', FALSE, 10);
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed, progress_percentage) VALUES (2, 'Budget Review', '2023-12-01', TRUE, 100);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (1, 5, 'Security Specialist', 30, 'Focus on compliance');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (1, 7, 'System Architect', 40, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (2, 8, 'Researcher', 25, 'Market data');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (2, 9, 'Writer', 20, 'Content creation');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (2, 10, 'Graphic Designer', 10, 'Creative');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, description, priority_level) VALUES ('System Update', '2024-01-01', '2024-03-01', 5, 'Pending', 'Patching core systems', 1);
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed, progress_percentage) VALUES (3, 'Patch Assessment', '2024-01-15', FALSE, 0);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (3, 6, 'SysAdmin', 20, 'Critical task');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (3, 5, 'Consultant', 5, 'Oversight');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Kelly', 'Harris', 'kelly.h@corp.com', 2, '2023-09-01', 66000, 'Active', '555-0111');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Liam', 'Martin', 'liam.m@corp.com', 3, '2023-09-15', 67000, 'Active', '555-0112');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Mia', 'Thompson', 'mia.t@corp.com', 1, '2023-10-01', 99000, 'Active', '555-0113');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES ('Noah', 'Garcia', 'noah.g@corp.com', 4, '2023-10-15', 72000, 'Active', '555-0114');
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed, progress_percentage) VALUES (3, 'Deployment', '2024-02-28', FALSE, 0);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (3, 11, 'Support', 10, 'On-call');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (3, 12, 'Documentation', 5, 'User manuals');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (3, 13, 'Test Lead', 40, 'QA');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, notes) VALUES (3, 14, 'Reviewer', 5, 'Approval');
ALTER TABLE projects ADD COLUMN created_by_user TEXT DEFAULT 'admin';
ALTER TABLE employee_details ADD COLUMN evaluation_score INTEGER;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_factor INTEGER DEFAULT 1;
ALTER TABLE project_milestones ADD COLUMN priority INTEGER DEFAULT 3;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE projects SET complexity_factor = 5 WHERE project_id = 1;
UPDATE projects SET complexity_factor = 3 WHERE project_id = 2;
UPDATE employee_details SET evaluation_score = 95 WHERE emp_id = 1;
UPDATE employee_details SET evaluation_score = 92 WHERE emp_id = 2;
UPDATE departments SET sector = 'IT', is_remote_friendly = TRUE WHERE dept_id = 1;
UPDATE departments SET sector = 'Marketing', is_remote_friendly = TRUE WHERE dept_id = 2;
UPDATE departments SET sector = 'Operations', is_remote_friendly = FALSE WHERE dept_id = 3;
UPDATE departments SET sector = 'Admin', is_remote_friendly = TRUE WHERE dept_id = 4;
ALTER TABLE employee_details ADD COLUMN emergency_contact TEXT;
ALTER TABLE employee_details ADD COLUMN passport_number TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_milestones ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE employee_details ADD COLUMN dietary_restriction TEXT;
ALTER TABLE employee_details ADD COLUMN preferred_language TEXT;
UPDATE projects SET category = 'Internal' WHERE project_id = 3;
UPDATE projects SET category = 'Client' WHERE project_id = 1;
UPDATE projects SET category = 'Growth' WHERE project_id = 2;
UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE departments SET region = 'South' WHERE dept_id = 2;
UPDATE departments SET region = 'East' WHERE dept_id = 3;
UPDATE departments SET region = 'West' WHERE dept_id = 4;
UPDATE employee_details SET preferred_language = 'EN' WHERE emp_id > 0;
ALTER TABLE employee_details ADD COLUMN secondary_email TEXT;
ALTER TABLE employee_details ADD COLUMN office_seat_number TEXT;
ALTER TABLE projects ADD COLUMN budget_approved_amount NUMERIC(15,2);
ALTER TABLE project_milestones ADD COLUMN is_visible_to_client BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN conference_room_id INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employee_details ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_details ADD COLUMN access_level_code INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
UPDATE projects SET budget_approved_amount = 100000.00 WHERE project_id = 1;
UPDATE projects SET budget_approved_amount = 50000.00 WHERE project_id = 2;
UPDATE projects SET budget_approved_amount = 25000.00 WHERE project_id = 3;
UPDATE employee_details SET access_level_code = 1 WHERE emp_id = 1;
UPDATE employee_details SET access_level_code = 2 WHERE emp_id = 2;
UPDATE employee_details SET access_level_code = 3 WHERE emp_id > 2;
UPDATE project_milestones SET is_visible_to_client = FALSE WHERE project_id = 3;
UPDATE employee_details SET training_hours_completed = 40 WHERE emp_id < 5;
UPDATE employee_details SET training_hours_completed = 20 WHERE emp_id >= 5;
ALTER TABLE employee_details ADD COLUMN marital_status TEXT;
ALTER TABLE employee_details ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN owner_group TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_ref TEXT;
ALTER TABLE project_milestones ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN blood_type TEXT;
ALTER TABLE employee_details ADD COLUMN graduation_year INTEGER;
UPDATE projects SET owner_group = 'Engineering' WHERE project_id = 1;
UPDATE projects SET owner_group = 'Marketing' WHERE project_id = 2;
UPDATE projects SET owner_group = 'IT' WHERE project_id = 3;
UPDATE employee_details SET years_of_experience = 10 WHERE emp_id = 1;
UPDATE employee_details SET years_of_experience = 5 WHERE emp_id = 2;
UPDATE employee_details SET years_of_experience = 3 WHERE emp_id > 2;
UPDATE project_assignments SET billable_rate = 150.00 WHERE project_id = 1;
UPDATE project_assignments SET billable_rate = 100.00 WHERE project_id = 2;
UPDATE project_assignments SET billable_rate = 120.00 WHERE project_id = 3;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
COMMIT;