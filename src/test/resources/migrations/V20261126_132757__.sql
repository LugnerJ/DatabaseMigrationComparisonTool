DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Berlin', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Paris', 400000.00);

INSERT INTO users (username, email, department_id, role) VALUES ('alice_eng', 'alice@company.com', 1, 'lead');
INSERT INTO users (username, email, department_id, role) VALUES ('bob_mark', 'bob@company.com', 2, 'manager');
INSERT INTO users (username, email, department_id, role) VALUES ('charlie_hr', 'charlie@company.com', 3, 'admin');
INSERT INTO users (username, email, department_id, role) VALUES ('david_fin', 'david@company.com', 4, 'analyst');
INSERT INTO users (username, email, department_id, role) VALUES ('eve_sales', 'eve@company.com', 5, 'manager');

INSERT INTO projects (name, description, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', 1, 'in-progress');
INSERT INTO projects (name, description, manager_id, status) VALUES ('Brand Refresh', 'Update corporate logo', 2, 'planned');
INSERT INTO projects (name, description, manager_id, status) VALUES ('Annual Audit', 'Financial reporting', 4, 'in-progress');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Setup VPC', 1, 10, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Migrate DB', 1, 40, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (2, 'Design Draft', 2, 20, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (3, 'Review Ledger', 1, 15, 4);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Research', 'Zurich', 900000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Mumbai', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Logistics', 'Sydney', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Geneva', 350000.00);
INSERT INTO departments (name, location, budget) VALUES ('IT', 'San Francisco', 600000.00);

UPDATE users SET performance_rating = 5 WHERE username = 'alice_eng';
UPDATE users SET performance_rating = 4 WHERE username = 'bob_mark';
UPDATE users SET performance_rating = 3 WHERE username = 'charlie_hr';
UPDATE users SET performance_rating = 5 WHERE username = 'david_fin';
UPDATE users SET performance_rating = 4 WHERE username = 'eve_sales';

UPDATE projects SET priority_level = 1 WHERE status = 'in-progress';
UPDATE projects SET priority_level = 3 WHERE status = 'planned';

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Security Review', 1, 8, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (2, 'Market Research', 3, 30, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (3, 'Compliance Check', 1, 20, 4);

ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;

INSERT INTO projects (name, description, manager_id, status) VALUES ('AI Initiative', 'Develop ML models', 1, 'planned');
INSERT INTO projects (name, description, manager_id, status) VALUES ('Supply Chain', 'Optimize logistics', 5, 'planned');

UPDATE projects SET cost_code = 'CC-100' WHERE name = 'Cloud Migration';
UPDATE projects SET cost_code = 'CC-200' WHERE name = 'Brand Refresh';
UPDATE projects SET cost_code = 'CC-300' WHERE name = 'Annual Audit';

DELETE FROM project_tasks WHERE estimated_hours < 5;

UPDATE users SET bio = 'Senior Engineer' WHERE username = 'alice_eng';
UPDATE users SET bio = 'Brand Specialist' WHERE username = 'bob_mark';
UPDATE users SET bio = 'HR Manager' WHERE username = 'charlie_hr';
UPDATE users SET bio = 'Financial Analyst' WHERE username = 'david_fin';
UPDATE users SET bio = 'Sales Director' WHERE username = 'eve_sales';

INSERT INTO users (username, email, department_id, role) VALUES ('frank_dev', 'frank@company.com', 1, 'developer');
INSERT INTO users (username, email, department_id, role) VALUES ('grace_legal', 'grace@company.com', 9, 'counsel');

ALTER TABLE projects ADD COLUMN compliance_req_met BOOLEAN;
ALTER TABLE departments ADD COLUMN iso_certified BOOLEAN;

UPDATE departments SET iso_certified = TRUE WHERE name IN ('Engineering', 'Finance');
UPDATE departments SET iso_certified = FALSE WHERE name IN ('Marketing', 'Human Resources', 'Sales');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'QA Testing', 2, 25, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (3, 'Document Review', 3, 5, 7);

ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE users ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE projects SET sponsor_department_id = 4 WHERE name = 'Annual Audit';
UPDATE projects SET sponsor_department_id = 1 WHERE name = 'Cloud Migration';
UPDATE projects SET sponsor_department_id = 2 WHERE name = 'Brand Refresh';

INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (1, 1, 'lead', 100);
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (1, 6, 'dev', 80);
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (3, 4, 'analyst', 60);
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (3, 7, 'legal', 20);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(500);

UPDATE project_tasks SET severity_level = 'low' WHERE priority > 2;
UPDATE project_tasks SET severity_level = 'critical' WHERE priority = 1;
UPDATE project_tasks SET severity_level = 'medium' WHERE priority = 2;

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, severity_level) VALUES (1, 'Documentation', 3, 5, 6, 'low');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, severity_level) VALUES (2, 'Campaign Launch', 2, 40, 2, 'medium');

UPDATE users SET slack_username = 'alice_eng' WHERE username = 'alice_eng';
UPDATE users SET slack_username = 'bob_mark' WHERE username = 'bob_mark';
UPDATE users SET slack_username = 'charlie_hr' WHERE username = 'charlie_hr';

ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;

UPDATE departments SET active_flag = TRUE WHERE id > 0;
UPDATE projects SET internal_visibility = TRUE WHERE status = 'in-progress';
UPDATE projects SET internal_visibility = FALSE WHERE status = 'planned';

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, severity_level) VALUES (1, 'Cleanup', 3, 2, 6, 'low');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, severity_level) VALUES (3, 'Final Signoff', 1, 5, 4, 'critical');

COMMIT;