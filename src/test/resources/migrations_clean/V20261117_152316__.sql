DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS internal_projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS service_account_mgr;
DROP USER IF EXISTS report_viewer;
CREATE USER service_account_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_level INTEGER
);
CREATE TABLE internal_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    start_date DATE,
    estimated_end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES internal_projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP
);
CREATE TABLE system_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES internal_projects(project_id),
    title VARCHAR(500),
    priority INTEGER,
    completion_percentage INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    employee_id INTEGER REFERENCES employee_profiles(emp_id),
    hours_allocated NUMERIC(10, 2),
    is_billable BOOLEAN
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_account_mgr;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO company_departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (2, 'Operations', 'Building B', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (3, 'Marketing', 'Building C', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (4, 'Human Resources', 'Building D', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employee_profiles VALUES (101, 1, 'Alice Smith', 'alice@company.com', '2020-01-15', TRUE, 5);
INSERT INTO employee_profiles VALUES (102, 1, 'Bob Jones', 'bob@company.com', '2021-03-22', TRUE, 3);
INSERT INTO employee_profiles VALUES (103, 2, 'Charlie Brown', 'charlie@company.com', '2019-11-05', TRUE, 4);
INSERT INTO internal_projects VALUES (5001, 'Alpha Migration', 101, '2023-01-01', '2024-01-01', 'ACTIVE');
INSERT INTO internal_projects VALUES (5002, 'Beta Optimization', 103, '2023-06-01', '2024-06-01', 'PLANNING');
INSERT INTO system_tasks VALUES (9001, 5001, 'Refactor Database Schema', 1, 80, '2023-12-31', 101);
INSERT INTO system_tasks VALUES (9002, 5001, 'Update Security Docs', 2, 50, '2023-12-15', 102);
INSERT INTO system_tasks VALUES (9003, 5002, 'Analyze Bottlenecks', 1, 10, '2024-02-01', 103);
INSERT INTO task_comments VALUES (10001, 9001, 101, 'Phase one complete.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (10002, 9001, 102, 'Awaiting code review.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (10003, 9002, 101, 'Need more resources here.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (8001, 9001, 101, 120.50, TRUE);
INSERT INTO project_assignments VALUES (8002, 9001, 102, 80.00, TRUE);
INSERT INTO project_assignments VALUES (8003, 9002, 102, 40.00, FALSE);
INSERT INTO project_assignments VALUES (8004, 9003, 103, 20.00, TRUE);
ALTER TABLE employee_profiles ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE internal_projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE system_tasks ADD COLUMN description_metadata TEXT;
ALTER TABLE project_members ADD COLUMN hours_per_week NUMERIC(5, 2);
UPDATE company_departments SET manager_name = 'Sarah Director' WHERE dept_id = 1;
UPDATE company_departments SET manager_name = 'Mike Manager' WHERE dept_id = 2;
UPDATE internal_projects SET priority_level = 'HIGH' WHERE project_id = 5001;
UPDATE internal_projects SET priority_level = 'MEDIUM' WHERE project_id = 5002;
UPDATE employee_profiles SET internal_phone_ext = 1001 WHERE emp_id = 101;
UPDATE employee_profiles SET internal_phone_ext = 1002 WHERE emp_id = 102;
UPDATE employee_profiles SET internal_phone_ext = 2001 WHERE emp_id = 103;
UPDATE system_tasks SET description_metadata = 'High priority refactor' WHERE task_id = 9001;
UPDATE system_tasks SET description_metadata = 'Standard documentation' WHERE task_id = 9002;
UPDATE system_tasks SET description_metadata = 'Preliminary research' WHERE task_id = 9003;
UPDATE project_members SET hours_per_week = 40.00 WHERE membership_id = 1;
UPDATE project_members SET hours_per_week = 20.00 WHERE membership_id = 2;
ALTER TABLE internal_projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE system_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN operational_cost_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
UPDATE internal_projects SET classification = 'CONFIDENTIAL';
UPDATE employee_profiles SET emergency_contact = 'Not Provided';
UPDATE system_tasks SET is_flagged = TRUE WHERE priority = 1;
UPDATE company_departments SET operational_cost_code = 'OP-001' WHERE dept_id = 1;
UPDATE company_departments SET operational_cost_code = 'OP-002' WHERE dept_id = 2;
UPDATE company_departments SET operational_cost_code = 'OP-003' WHERE dept_id = 3;
UPDATE company_departments SET operational_cost_code = 'OP-004' WHERE dept_id = 4;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
UPDATE project_assignments SET phase_name = 'DEVELOPMENT' WHERE hours_allocated > 50;
UPDATE project_assignments SET phase_name = 'PLANNING' WHERE hours_allocated <= 50;
COMMIT;