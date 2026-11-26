DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS app_service_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    owner_id INTEGER REFERENCES users_system(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_assigned TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed_percentage INTEGER
);

CREATE ROLE app_user_role;

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_user_role TO app_service_user;

GRANT SELECT, INSERT, UPDATE ON users_system TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;

GRANT USAGE, SELECT ON SEQUENCE users_system_user_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE project_members_membership_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO app_user_role;

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_name, owner_id, budget, status, priority_level) VALUES ('Alpha System Migration', 1, 50000.00, 'in-progress', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Initial Schema Design', 1, 40, 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Data Migration Scripting', 1, 80, 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Security Review', 1, 20, 0);

INSERT INTO users_system (username, email) VALUES ('dev_user', 'dev@internal.corp');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Frontend Components', 2, 60, 25);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'API Integration', 2, 45, 10);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Unit Testing', 2, 30, 0);

INSERT INTO users_system (username, email) VALUES ('qa_tester', 'qa@internal.corp');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 3, 'Quality Assurance');

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Test Case Writing', 3, 20, 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Integration Testing', 3, 50, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Bug Reporting', 3, 15, 0);

INSERT INTO users_system (username, email) VALUES ('project_lead', 'lead@internal.corp');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 4, 'Manager');

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Project Planning', 4, 10, 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Stakeholder Meeting', 4, 5, 100);

ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT DEFAULT 'medium';
ALTER TABLE project_members ADD COLUMN department_code TEXT DEFAULT 'ENG';
ALTER TABLE users_system ADD COLUMN employee_rank INTEGER DEFAULT 1;

UPDATE projects SET status = 'active' WHERE project_name = 'Alpha System Migration';
UPDATE project_tasks SET priority_label = 'high' WHERE estimated_hours > 50;
UPDATE users_system SET employee_rank = 5 WHERE username = 'admin_user';

INSERT INTO users_system (username, email) VALUES ('temp_user_a', 'a@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_b', 'b@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_c', 'c@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_d', 'd@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_e', 'e@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_f', 'f@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_g', 'g@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_h', 'h@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_i', 'i@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_j', 'j@example.com');

UPDATE users_system SET is_active = FALSE WHERE username LIKE 'temp_%';

ALTER TABLE project_tasks ADD COLUMN audit_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER REFERENCES users_system(user_id);
ALTER TABLE projects ADD COLUMN project_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE users_system ADD COLUMN user_pref_language TEXT DEFAULT 'en';
ALTER TABLE users_system ADD COLUMN max_concurrent_sessions INTEGER DEFAULT 3;