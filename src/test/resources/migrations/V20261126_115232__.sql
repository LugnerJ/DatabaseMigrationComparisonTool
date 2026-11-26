DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS data_analyst_user;

CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_allocation DECIMAL(15, 2)
);

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city_name VARCHAR(100),
    country_name VARCHAR(100),
    floor_number INTEGER,
    building_capacity INTEGER
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE project_teams (
    team_id INTEGER PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    lead_user_id INTEGER REFERENCES system_users(user_id),
    established_date DATE
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    team_id INTEGER REFERENCES project_teams(team_id),
    task_id INTEGER REFERENCES employee_tasks(task_id),
    allocation_percentage NUMERIC(5, 2),
    assigned_date DATE,
    notes TEXT
);

INSERT INTO company_departments (department_id, department_name, department_code, budget_allocation) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO company_departments (department_id, department_name, department_code, budget_allocation) VALUES (2, 'Marketing', 'MKT', 250000.00);
INSERT INTO company_departments (department_id, department_name, department_code, budget_allocation) VALUES (3, 'HR', 'HRD', 150000.00);

INSERT INTO system_users (username, email_address, role_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO system_users (username, email_address, role_level) VALUES ('staff_a', 'staffa@corp.com', 1);
INSERT INTO system_users (username, email_address, role_level) VALUES ('staff_b', 'staffb@corp.com', 1);

INSERT INTO project_teams (team_id, team_name, department_id, lead_user_id) VALUES (101, 'Alpha Team', 1, 1);
INSERT INTO project_teams (team_id, team_name, department_id, lead_user_id) VALUES (102, 'Beta Team', 1, 2);

INSERT INTO employee_tasks (task_id, task_description, assigned_user_id, priority_level) VALUES (5001, 'Refactor legacy code', 2, 1);
INSERT INTO employee_tasks (task_id, task_description, assigned_user_id, priority_level) VALUES (5002, 'Update internal documentation', 3, 2);

INSERT INTO project_assignments (assignment_id, project_id, team_id, task_id, allocation_percentage) VALUES (1, 999, 101, 5001, 100.00);
INSERT INTO project_assignments (assignment_id, project_id, team_id, task_id, allocation_percentage) VALUES (2, 888, 102, 5002, 50.00);

GRANT SELECT, INSERT, UPDATE ON company_departments TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON system_users TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_teams TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_analyst_user;

GRANT ALL PRIVILEGES ON company_departments TO service_account_admin;
GRANT ALL PRIVILEGES ON system_users TO service_account_admin;
GRANT ALL PRIVILEGES ON project_teams TO service_account_admin;
GRANT ALL PRIVILEGES ON employee_tasks TO service_account_admin;
GRANT ALL PRIVILEGES ON project_assignments TO service_account_admin;

ALTER TABLE company_departments ADD COLUMN region_name VARCHAR(50);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_teams ADD COLUMN project_budget DECIMAL(15, 2);
ALTER TABLE employee_tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;

UPDATE company_departments SET region_name = 'North America' WHERE department_id = 1;
UPDATE company_departments SET region_name = 'Europe' WHERE department_id = 2;
UPDATE company_departments SET region_name = 'Asia' WHERE department_id = 3;

UPDATE system_users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE system_users SET phone_number = '555-0102' WHERE username = 'staff_a';
UPDATE system_users SET phone_number = '555-0103' WHERE username = 'staff_b';

UPDATE project_teams SET project_budget = 100000.00 WHERE team_id = 101;
UPDATE project_teams SET project_budget = 50000.00 WHERE team_id = 102;

UPDATE employee_tasks SET status_code = 'OPEN' WHERE task_id = 5001;
UPDATE employee_tasks SET status_code = 'IN_PROGRESS' WHERE task_id = 5002;

UPDATE project_assignments SET completion_date = '2023-12-31' WHERE assignment_id = 1;
UPDATE project_assignments SET completion_date = '2024-06-30' WHERE assignment_id = 2;

ALTER TABLE company_departments ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN address_line_1 TEXT;
ALTER TABLE project_teams ADD COLUMN sprint_duration_days INTEGER DEFAULT 14;
ALTER TABLE employee_tasks ADD COLUMN effort_hours DECIMAL(5, 1);
ALTER TABLE project_assignments ADD COLUMN approved_by_user_id INTEGER;

UPDATE company_departments SET is_taxable = FALSE WHERE department_id = 3;
UPDATE system_users SET address_line_1 = '123 Main St' WHERE user_id = 1;
UPDATE project_teams SET sprint_duration_days = 21 WHERE team_id = 101;
UPDATE employee_tasks SET effort_hours = 40.5 WHERE task_id = 5001;
UPDATE project_assignments SET approved_by_user_id = 1 WHERE assignment_id = 1;

ALTER TABLE company_departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN city_residence VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN repository_url TEXT;
ALTER TABLE employee_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE company_departments SET manager_email = 'mgr1@corp.com' WHERE department_id = 1;
UPDATE system_users SET city_residence = 'New York' WHERE user_id = 1;
UPDATE project_teams SET repository_url = 'https://git.corp.com/alpha' WHERE team_id = 101;
UPDATE employee_tasks SET labels = 'bug,fix' WHERE task_id = 5001;
UPDATE project_assignments SET is_billable = FALSE WHERE assignment_id = 2;

ALTER TABLE company_departments ADD COLUMN floor_access_code INTEGER;
ALTER TABLE system_users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN Slack_channel VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_score INTEGER;

UPDATE company_departments SET floor_access_code = 9988 WHERE department_id = 1;
UPDATE system_users SET emergency_contact = 'John Doe' WHERE user_id = 1;
UPDATE project_teams SET Slack_channel = '#alpha-team' WHERE team_id = 101;
UPDATE employee_tasks SET category = 'Development' WHERE task_id = 5001;
UPDATE project_assignments SET review_score = 5 WHERE assignment_id = 1;

ALTER TABLE company_departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE system_users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_teams ADD COLUMN mission_statement TEXT;
ALTER TABLE employee_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_note TEXT;

UPDATE company_departments SET internal_mail_stop = 'MS-1' WHERE department_id = 1;
UPDATE system_users SET certification_level = 'Senior' WHERE user_id = 1;
UPDATE project_teams SET mission_statement = 'Build fast' WHERE team_id = 101;
UPDATE employee_tasks SET severity_score = 3 WHERE task_id = 5001;
UPDATE project_assignments SET feedback_note = 'Great work' WHERE assignment_id = 1;