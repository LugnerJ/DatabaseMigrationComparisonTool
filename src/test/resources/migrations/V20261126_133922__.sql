DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    rank_level INTEGER DEFAULT 1,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_auth(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_auth(id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Legal', 150000.00);

INSERT INTO users_auth (username, email, dept_id, rank_level) VALUES ('admin_user', 'admin@corp.com', 1, 10);
INSERT INTO users_auth (username, email, dept_id, rank_level) VALUES ('dev_one', 'dev1@corp.com', 1, 5);
INSERT INTO users_auth (username, email, dept_id, rank_level) VALUES ('marketer_one', 'mkt1@corp.com', 2, 4);

INSERT INTO projects (title, description, owner_id, status) VALUES ('Cloud Migration', 'Migrating legacy infra to cloud', 1, 'in_progress');
INSERT INTO projects (title, description, owner_id, status) VALUES ('Global Launch', 'Marketing campaign launch', 1, 'planned');
INSERT INTO projects (title, description, owner_id, status) VALUES ('HR Portal Upgrade', 'Refactoring portal', 1, 'backlog');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, completion_percentage) VALUES (1, 'Setup VPC', 2, 5, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, completion_percentage) VALUES (1, 'IAM setup', 2, 4, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, completion_percentage) VALUES (1, 'DB migration', 2, 5, 20);

ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN access_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;

UPDATE departments SET office_location = 'New York' WHERE name = 'Engineering';
UPDATE departments SET office_location = 'London' WHERE name = 'Marketing';
UPDATE departments SET office_location = 'Tokyo' WHERE name = 'Sales';
UPDATE departments SET office_location = 'Berlin' WHERE name = 'Legal';
UPDATE departments SET office_location = 'Paris' WHERE name = 'Human Resources';

UPDATE users_auth SET access_level = 'FULL_ACCESS' WHERE rank_level > 8;
UPDATE users_auth SET access_level = 'READ_ONLY' WHERE rank_level <= 3;
UPDATE users_auth SET access_level = 'EDITOR' WHERE rank_level BETWEEN 4 AND 8;

UPDATE projects SET category = 'Infrastructure' WHERE title = 'Cloud Migration';
UPDATE projects SET category = 'Advertising' WHERE title = 'Global Launch';
UPDATE projects SET category = 'Internal' WHERE title = 'HR Portal Upgrade';

UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 5;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 4;
UPDATE project_tasks SET estimated_hours = 10 WHERE priority < 4;

UPDATE departments SET head_of_dept = 'Alice Smith' WHERE name = 'Engineering';
UPDATE departments SET head_of_dept = 'Bob Jones' WHERE name = 'Marketing';
UPDATE departments SET head_of_dept = 'Charlie Brown' WHERE name = 'Human Resources';
UPDATE departments SET head_of_dept = 'Diana Prince' WHERE name = 'Sales';
UPDATE departments SET head_of_dept = 'Edward Norton' WHERE name = 'Legal';

UPDATE projects SET public_facing = TRUE WHERE category = 'Advertising';
UPDATE projects SET public_facing = FALSE WHERE category != 'Advertising';

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Campaign Manager');

ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;

UPDATE users_auth SET preferred_language = 'EN-US';
UPDATE project_tasks SET severity_level = 'CRITICAL' WHERE priority > 4;
UPDATE project_tasks SET severity_level = 'LOW' WHERE priority <= 2;
UPDATE project_tasks SET severity_level = 'MEDIUM' WHERE priority = 3;

ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);

UPDATE projects SET security_classification = 'CONFIDENTIAL' WHERE status = 'in_progress';
UPDATE projects SET security_classification = 'PUBLIC' WHERE status = 'planned';
UPDATE projects SET security_classification = 'INTERNAL' WHERE status = 'backlog';

ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN board_type VARCHAR(50);

UPDATE projects SET board_type = 'KANBAN';
UPDATE projects SET approval_required = FALSE WHERE status = 'backlog';

ALTER TABLE users_auth ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN sprint_start DATE;
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;

UPDATE departments SET establishment_year = 2000;
UPDATE projects SET budget_limit = 50000 WHERE category = 'Infrastructure';
UPDATE projects SET budget_limit = 20000 WHERE category != 'Infrastructure';

ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);

UPDATE projects SET methodology = 'AGILE';
UPDATE project_tasks SET is_milestone = TRUE WHERE priority = 5;
UPDATE users_auth SET timezone = 'UTC';

ALTER TABLE users_auth ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;

UPDATE departments SET compliance_level = 'ISO-27001';
UPDATE projects SET objective = 'Efficiency gain';

ALTER TABLE users_auth ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN roadmap_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN core_focus VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN launch_date DATE;

UPDATE departments SET core_focus = 'Development';
ALTER TABLE users_auth ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100)