DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_generator;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role_name VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 100000.00);

INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 1);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2021-03-22', 1);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', '2019-11-05', 2);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id) VALUES ('Diana', 'Prince', 'diana.prince@corp.com', '2022-07-10', 3);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id) VALUES ('Edward', 'Norton', 'edward.norton@corp.com', '2023-01-20', 4);

INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Alpha Platform', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Beta Integration', '2023-02-01', '2023-06-30', 'Completed', 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Gamma Migration', '2023-03-01', '2023-09-30', 'Planned', 3);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Delta Analytics', '2023-04-01', '2023-12-31', 'On Hold', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Epsilon Security', '2023-05-01', '2024-01-31', 'In Progress', 1);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Software Engineer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 4, 'Sales Representative');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 5, 'HR Coordinator');

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed) VALUES (1, 'Setup DB schemas', 1, '2023-01-15', TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed) VALUES (1, 'Implement Auth API', 2, '2023-02-15', FALSE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed) VALUES (2, 'Prepare marketing materials', 3, '2023-03-15', TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed) VALUES (3, 'Client discovery calls', 4, '2023-04-15', FALSE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed) VALUES (4, 'Employee survey setup', 5, '2023-05-15', FALSE);

ALTER TABLE employee_details ADD COLUMN bio TEXT;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('R&D', 'Lab 1', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building F', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Logistics', 'Building G', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building H', 600000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building I', 300000.00);

UPDATE employee_details SET bio = 'Senior developer with 10 years experience' WHERE id = 1;
UPDATE employee_details SET bio = 'Full stack enthusiast' WHERE id = 2;
UPDATE employee_details SET bio = 'Market strategist' WHERE id = 3;
UPDATE employee_details SET bio = 'Expert in sales cycles' WHERE id = 4;
UPDATE employee_details SET bio = 'HR management professional' WHERE id = 5;

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN home_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(10);
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority) VALUES (1, 'Security audit', 1, '2023-06-01', FALSE, 40, 'High');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority) VALUES (1, 'Performance tuning', 2, '2023-06-15', FALSE, 20, 'Medium');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority) VALUES (2, 'Campaign review', 3, '2023-06-30', FALSE, 10, 'Low');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority) VALUES (3, 'Pipeline design', 4, '2023-07-15', FALSE, 80, 'High');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority) VALUES (4, 'Retention analysis', 5, '2023-08-01', FALSE, 30, 'Medium');

UPDATE projects SET internal_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE id = 2;
UPDATE projects SET internal_code = 'PROJ-003' WHERE id = 3;
UPDATE projects SET internal_code = 'PROJ-004' WHERE id = 4;
UPDATE projects SET internal_code = 'PROJ-005' WHERE id = 5;

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_estimated_cost NUMERIC(15, 2) DEFAULT 0.00;

UPDATE departments SET region = 'North' WHERE id = 1;
UPDATE departments SET region = 'South' WHERE id = 2;
UPDATE departments SET region = 'East' WHERE id = 3;
UPDATE departments SET region = 'West' WHERE id = 4;
UPDATE departments SET region = 'North' WHERE id = 5;

UPDATE projects SET total_estimated_cost = 50000 WHERE id = 1;
UPDATE projects SET total_estimated_cost = 25000 WHERE id = 2;
UPDATE projects SET total_estimated_cost = 30000 WHERE id = 3;
UPDATE projects SET total_estimated_cost = 10000 WHERE id = 4;
UPDATE projects SET total_estimated_cost = 60000 WHERE id = 5;

ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_members ADD COLUMN assigned_hours_per_week INTEGER DEFAULT 40;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);

UPDATE projects SET sponsor_name = 'Executive Board' WHERE id = 1;
UPDATE projects SET sponsor_name = 'Marketing VP' WHERE id = 2;
UPDATE projects SET sponsor_name = 'Sales Director' WHERE id = 3;
UPDATE projects SET sponsor_name = 'Operations Lead' WHERE id = 4;
UPDATE projects SET sponsor_name = 'Security Chief' WHERE id = 5;

ALTER TABLE employee_details ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN audit_trail VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20) DEFAULT 'Read';

UPDATE departments SET capacity = 50 WHERE id = 1;
UPDATE departments SET capacity = 30 WHERE id = 2;
UPDATE departments SET capacity = 40 WHERE id = 3;
UPDATE departments SET capacity = 20 WHERE id = 4;
UPDATE departments SET capacity = 25 WHERE id = 5;

INSERT INTO departments (name, location, budget, region, office_code, capacity) VALUES ('IT', 'Building J', 800000.00, 'West', 'OFF-01', 100);
INSERT INTO departments (name, location, budget, region, office_code, capacity) VALUES ('R&D-Labs', 'Lab 2', 900000.00, 'North', 'OFF-02', 200);
INSERT INTO departments (name, location, budget, region, office_code, capacity) VALUES ('Warehouse', 'Building K', 150000.00, 'East', 'OFF-03', 150);
INSERT INTO departments (name, location, budget, region, office_code, capacity) VALUES ('Customer-Success', 'Building L', 250000.00, 'South', 'OFF-04', 75);
INSERT INTO departments (name, location, budget, region, office_code, capacity) VALUES ('Public Relations', 'Building M', 100000.00, 'West', 'OFF-05', 40);

ALTER TABLE employee_details ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN project_clearance_level INTEGER DEFAULT 1;

UPDATE employee_details SET salary_grade = 5 WHERE id = 1;
UPDATE employee_details SET salary_grade = 4 WHERE id = 2;
UPDATE employee_details SET salary_grade = 3 WHERE id = 3;
UPDATE employee_details SET salary_grade = 4 WHERE id = 4;
UPDATE employee_details SET salary_grade = 2 WHERE id = 5;

UPDATE projects SET billing_cycle = 'Monthly' WHERE id = 1;
UPDATE projects SET billing_cycle = 'Quarterly' WHERE id = 2;
UPDATE projects SET billing_cycle = 'Annually' WHERE id = 3;
UPDATE projects SET billing_cycle = 'Monthly' WHERE id = 4;
UPDATE projects SET billing_cycle = 'Quarterly' WHERE id = 5;

ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'English';
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_team_lead BOOLEAN DEFAULT FALSE;

UPDATE departments SET head_of_department = 'John Doe' WHERE id = 1;
UPDATE departments SET head_of_department = 'Jane Doe' WHERE id = 2;
UPDATE departments SET head_of_department = 'Mark Twain' WHERE id = 3;
UPDATE departments SET head_of_department = 'Emily Blunt' WHERE id = 4;
UPDATE departments SET head_of_department = 'Chris Pratt' WHERE id = 5;

UPDATE projects SET project_owner_email = 'owner@corp.com' WHERE id = 1;
UPDATE projects SET project_owner_email = 'lead@corp.com' WHERE id = 2;
UPDATE projects SET project_owner_email = 'manager@corp.com' WHERE id = 3;
UPDATE projects SET project_owner_email = 'admin@corp.com' WHERE id = 4;
UPDATE projects SET project_owner_email = 'director@corp.com' WHERE id = 5;

ALTER TABLE employee_details ADD COLUMN github_username VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN last_login_date DATE;

UPDATE departments SET floor_number = 1 WHERE id = 1;
UPDATE departments SET floor_number = 2 WHERE id = 2;
UPDATE departments SET floor_number = 3 WHERE id = 3;
UPDATE departments SET floor_number = 4 WHERE id = 4;
UPDATE departments SET floor_number = 5 WHERE id = 5;

UPDATE projects SET complexity_score = 10 WHERE id = 1;
UPDATE projects SET complexity_score = 5 WHERE id = 2;
UPDATE projects SET complexity_score = 8 WHERE id = 3;
UPDATE projects SET complexity_score = 3 WHERE id = 4;
UPDATE projects SET complexity_score = 7 WHERE id = 5;