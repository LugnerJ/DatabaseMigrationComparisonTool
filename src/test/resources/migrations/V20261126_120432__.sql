DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_user;

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_code VARCHAR(50),
    department_head VARCHAR(100)
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(id),
    hire_date DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_metadata TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    employment_type VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES user_profiles(id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES user_profiles(id),
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    task_type VARCHAR(50),
    notes TEXT,
    created_by INTEGER REFERENCES user_profiles(id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

INSERT INTO company_departments (name, budget_code, department_head) VALUES ('Engineering', 'ENG-001', 'Alice Smith');
INSERT INTO company_departments (name, budget_code, department_head) VALUES ('Marketing', 'MKT-002', 'Bob Johnson');
INSERT INTO company_departments (name, budget_code, department_head) VALUES ('Finance', 'FIN-003', 'Charlie Davis');
INSERT INTO company_departments (name, budget_code, department_head) VALUES ('HR', 'HR-004', 'Diana Prince');
INSERT INTO company_departments (name, budget_code, department_head) VALUES ('Operations', 'OPS-005', 'Edward Norton');

INSERT INTO user_profiles (username, email, department_id, hire_date, is_admin) VALUES ('admin_user', 'admin@example.com', 1, '2020-01-01', TRUE);
INSERT INTO user_profiles (username, email, department_id, hire_date, is_admin) VALUES ('dev_one', 'dev1@example.com', 1, '2021-05-15', FALSE);
INSERT INTO user_profiles (username, email, department_id, hire_date, is_admin) VALUES ('dev_two', 'dev2@example.com', 1, '2021-06-20', FALSE);
INSERT INTO user_profiles (username, email, department_id, hire_date, is_admin) VALUES ('mkt_lead', 'mkt@example.com', 2, '2022-02-10', FALSE);

INSERT INTO projects (title, description, start_date, end_date, budget, status, priority_level, owner_id) VALUES ('Core Migration', 'Database architecture overhaul', '2023-01-01', '2023-12-31', 50000.00, 'IN_PROGRESS', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, budget, status, priority_level, owner_id) VALUES ('Campaign 2024', 'Annual marketing push', '2024-01-01', '2024-06-01', 25000.00, 'PLANNING', 2, 4);

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, completed, estimated_hours, complexity_score, task_type) VALUES (1, 'Setup Tables', '2023-02-01 10:00:00', 2, TRUE, 8, 3, 'Dev');
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, completed, estimated_hours, complexity_score, task_type) VALUES (1, 'Optimize Index', '2023-03-01 10:00:00', 3, FALSE, 16, 5, 'Dev');
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, completed, estimated_hours, complexity_score, task_type) VALUES (1, 'Security Review', '2023-04-01 10:00:00', 1, FALSE, 4, 8, 'Security');

ALTER TABLE company_departments ADD COLUMN description TEXT;
ALTER TABLE company_departments ADD COLUMN location VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;

ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE user_profiles ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN office_desk_id VARCHAR(20);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN requires_vpn BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner INTEGER;

UPDATE user_profiles SET bio = 'Fullstack Developer' WHERE id = 2;
UPDATE user_profiles SET bio = 'Database Administrator' WHERE id = 1;
UPDATE projects SET version_tag = 'v1.0.0' WHERE id = 1;
UPDATE project_tasks SET priority_label = 'High' WHERE id = 1;

INSERT INTO project_members (project_id, user_id, assigned_role, is_lead) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_members (project_id, user_id, assigned_role, is_lead) VALUES (1, 2, 'Lead Developer', FALSE);
INSERT INTO project_members (project_id, user_id, assigned_role, is_lead) VALUES (2, 4, 'Marketing Lead', TRUE);

SELECT * FROM company_departments;
SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;