DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

CREATE ROLE manager_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO employee_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO users (username, email, department_id, is_admin) VALUES ('admin_user', 'admin@corp.com', 1, TRUE);
INSERT INTO users (username, email, department_id) VALUES ('dev_one', 'dev1@corp.com', 1);

INSERT INTO projects (owner_id, title, description, priority) VALUES (1, 'Database Migration', 'Migrate production cluster', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 2, 'Schema Cleanup', 10);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 2, 'Data Validation', 20);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

INSERT INTO users (username, email, department_id, phone_number, office_location) VALUES ('tester_one', 'test1@corp.com', 2, '555-0101', 'Floor 2');
INSERT INTO users (username, email, department_id, phone_number, office_location) VALUES ('tester_two', 'test2@corp.com', 2, '555-0102', 'Floor 2');
INSERT INTO projects (owner_id, title, description, progress_percentage, cost_center, category) VALUES (1, 'Brand Refresh', 'New logo rollout', 50, 'MKT-01', 'Publicity');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours, status) VALUES (2, 3, 'Design review', 5, 'in-progress');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours, status) VALUES (2, 4, 'Social media assets', 15, 'pending');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE title = 'Database Migration';
UPDATE project_tasks SET actual_hours = 2 WHERE task_name = 'Schema Cleanup';

ALTER TABLE users ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 2;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';

INSERT INTO departments (name, budget, manager_name, region) VALUES ('HR', 100000.00, 'Jane Doe', 'North');
INSERT INTO departments (name, budget, manager_name, region) VALUES ('Finance', 300000.00, 'John Smith', 'East');

ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN employment_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 1;

INSERT INTO users (username, email, department_id, birth_date) VALUES ('hr_rep', 'hr@corp.com', 3, '1980-05-20');
INSERT INTO users (username, email, department_id, birth_date) VALUES ('fin_analyst', 'fin@corp.com', 4, '1992-11-15');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;

UPDATE projects SET version_number = 2 WHERE title = 'Database Migration';
UPDATE users SET office_location = 'HQ' WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;

INSERT INTO project_tasks (project_id, task_name, estimated_hours, is_blocked) VALUES (1, 'Final UAT', 40, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, is_blocked) VALUES (2, 'Campaign Launch', 8, FALSE);

ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);

UPDATE departments SET department_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET department_code = 'MKT' WHERE name = 'Marketing';
UPDATE departments SET department_code = 'HR' WHERE name = 'HR';
UPDATE departments SET department_code = 'FIN' WHERE name = 'Finance';

ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20) DEFAULT 'low';
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);

INSERT INTO projects (owner_id, title, description, category, risk_factor) VALUES (1, 'Internal Audit', 'Quarterly compliance check', 'Internal', 'high');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status) VALUES (3, 'Compliance review', 100, 'pending');

ALTER TABLE users ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

UPDATE users SET security_clearance = 5 WHERE username = 'admin_user';
UPDATE users SET preferred_language = 'fr' WHERE username = 'dev_one';

ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

UPDATE project_tasks SET review_needed = TRUE, reviewer_id = 1 WHERE task_name = 'Compliance review';

ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);

UPDATE departments SET office_phone = '555-9000' WHERE department_code = 'ENG';
UPDATE departments SET office_phone = '555-9001' WHERE department_code = 'MKT';

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);

UPDATE projects SET budget_estimate = 50000.00 WHERE title = 'Database Migration';
UPDATE projects SET stakeholder_email = 'stakeholder@corp.com' WHERE title = 'Brand Refresh';

ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);

UPDATE users SET nickname = 'Admin' WHERE username = 'admin_user';
UPDATE users SET nickname = 'Dev' WHERE username = 'dev_one';

ALTER TABLE project_tasks ADD COLUMN start_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN end_time TIMESTAMP;

ALTER TABLE projects ADD COLUMN goal_statement TEXT;
ALTER TABLE projects ADD COLUMN impact_area VARCHAR(100);

UPDATE projects SET goal_statement = 'Improve throughput', impact_area = 'Performance' WHERE title = 'Database Migration';
UPDATE projects SET goal_statement = 'Modernize identity', impact_area = 'Marketing' WHERE title = 'Brand Refresh';

ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);

UPDATE departments SET building_name = 'Tech Wing' WHERE department_code = 'ENG';
UPDATE departments SET building_name = 'Creative Block' WHERE department_code = 'MKT';

ALTER TABLE users ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE users ADD COLUMN photo_url VARCHAR(500);

UPDATE users SET active_directory_guid = 'AD-998877' WHERE username = 'admin_user';
UPDATE users SET active_directory_guid = 'AD-112233' WHERE username = 'dev_one';

ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;

UPDATE project_tasks SET quality_rating = 5, complexity_level = 3 WHERE task_name = 'Schema Cleanup';
UPDATE project_tasks SET quality_rating = 4, complexity_level = 2 WHERE task_name = 'Data Validation';

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;

UPDATE projects SET project_lead_id = 1 WHERE title = 'Database Migration';
UPDATE projects SET project_lead_id = 2 WHERE title = 'Brand Refresh';