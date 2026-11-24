DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_assignments TO developer_user;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO projects (project_name, description, budget, start_date) VALUES ('Alpha', 'Development of Alpha Module', 50000.00, '2023-01-01');
INSERT INTO projects (project_name, description, budget, start_date) VALUES ('Beta', 'Development of Beta Module', 75000.00, '2023-02-01');
INSERT INTO tasks (project_id, task_title, priority, status) VALUES (1, 'Initial Setup', 1, 'In Progress');
INSERT INTO tasks (project_id, task_title, priority, status) VALUES (1, 'Database Design', 2, 'Pending');
INSERT INTO tasks (project_id, task_title, priority, status) VALUES (2, 'API Integration', 1, 'Pending');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Manager');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Alpha';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Beta';
UPDATE tasks SET complexity_score = 5 WHERE task_title = 'Initial Setup';
UPDATE tasks SET tags = 'infrastructure,init' WHERE task_title = 'Initial Setup';
INSERT INTO users (username, email, full_name, department) VALUES ('dev1', 'dev1@corp.com', 'John Doe', 'Engineering');
INSERT INTO users (username, email, full_name, department) VALUES ('dev2', 'dev2@corp.com', 'Jane Smith', 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Developer');
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (1, 'Code Review', 3, 'Pending', 2);
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (2, 'Frontend Mockups', 2, 'Pending', 4);
ALTER TABLE users ALTER COLUMN full_name SET DEFAULT 'Unknown';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE task_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Member';
INSERT INTO users (username, email, full_name, department) VALUES ('tester1', 'qa@corp.com', 'Tester One', 'QA');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Tester');
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (1, 'System Testing', 1, 'Pending', 8);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN assigned_to_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN description_long TEXT;
UPDATE projects SET is_completed = FALSE WHERE project_id = 1;
UPDATE projects SET is_completed = FALSE WHERE project_id = 2;
INSERT INTO users (username, email, full_name, department) VALUES ('mgr1', 'mgr1@corp.com', 'Manager One', 'Management');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Manager');
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (2, 'Documentation', 4, 'Pending', 3);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
UPDATE projects SET region = 'EMEA' WHERE project_id = 1;
UPDATE projects SET region = 'APAC' WHERE project_id = 2;
UPDATE projects SET category = 'Software' WHERE project_id = 1;
UPDATE projects SET category = 'Services' WHERE project_id = 2;
INSERT INTO users (username, email, full_name, department) VALUES ('hr1', 'hr1@corp.com', 'HR One', 'HR');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Stakeholder');
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (2, 'Training Sessions', 3, 'Pending', 5);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_budget NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN actual_budget NUMERIC(12, 2);
UPDATE projects SET owner_id = 1 WHERE project_id = 1;
UPDATE projects SET owner_id = 5 WHERE project_id = 2;
INSERT INTO users (username, email, full_name, department) VALUES ('it_admin', 'it@corp.com', 'IT Admin', 'IT');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 7, 'System Admin');
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (1, 'Server Migration', 5, 'Pending', 10);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
UPDATE projects SET methodology = 'Agile' WHERE project_id = 1;
UPDATE projects SET methodology = 'Waterfall' WHERE project_id = 2;
UPDATE projects SET currency = 'USD' WHERE project_id = 1;
UPDATE projects SET currency = 'EUR' WHERE project_id = 2;
INSERT INTO users (username, email, full_name, department) VALUES ('contractor1', 'c1@corp.com', 'Contractor One', 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 8, 'Contractor');
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (2, 'Integration Test', 2, 'Pending', 6);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_start DATE;
ALTER TABLE projects ADD COLUMN maintenance_end DATE;
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN mitigation_plan TEXT;
UPDATE users SET job_title = 'Director' WHERE username = 'admin_user';
UPDATE users SET job_title = 'Developer' WHERE username = 'dev1';
UPDATE users SET job_title = 'Developer' WHERE username = 'dev2';
UPDATE users SET job_title = 'QA Engineer' WHERE username = 'tester1';
UPDATE tasks SET risk_level = 'Low' WHERE task_id = 1;
UPDATE tasks SET risk_level = 'High' WHERE task_id = 3;
INSERT INTO users (username, email, full_name, department) VALUES ('audit1', 'audit@corp.com', 'Auditor One', 'Finance');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 9, 'Auditor');
INSERT INTO tasks (project_id, task_title, priority, status, complexity_score) VALUES (1, 'Compliance Check', 1, 'Pending', 4)