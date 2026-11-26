DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_score INTEGER
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_rating INTEGER,
    milestone_id INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
INSERT INTO users (username, email, access_level, department_code) VALUES ('admin_user', 'admin@corp.com', 10, 'IT');
INSERT INTO users (username, email, access_level, department_code) VALUES ('dev_lead', 'lead@corp.com', 5, 'DEV');
INSERT INTO projects (title, description, budget, status, owner_id, priority_score) VALUES ('Alpha Project', 'Core Infrastructure migration', 50000.00, 'OPEN', 1, 10);
INSERT INTO projects (title, description, budget, status, owner_id, priority_score) VALUES ('Beta Project', 'Frontend Refactoring', 25000.00, 'IN_PROGRESS', 2, 8);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours, complexity_rating) VALUES (1, 1, 'Initial Setup', 10, 3);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours, complexity_rating) VALUES (1, 2, 'Security Hardening', 40, 9);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours, complexity_rating) VALUES (2, 2, 'API Documentation', 20, 5);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 'temp3@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 'temp4@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 'temp5@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_6', 'temp6@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_7', 'temp7@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_8', 'temp8@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_9', 'temp9@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_10', 'temp10@example.com');
INSERT INTO project_tasks (project_id, task_name) SELECT project_id, 'Generic Task ' || generate_series(1, 20) FROM projects;
UPDATE project_tasks SET estimated_hours = (task_id % 50) + 1 WHERE estimated_hours IS NULL;
UPDATE project_tasks SET complexity_rating = (task_id % 10) + 1 WHERE complexity_rating IS NULL;
UPDATE projects SET budget = budget * 1.1 WHERE priority_score > 5;
UPDATE users SET is_active = FALSE WHERE username LIKE 'temp_%';
DELETE FROM project_tasks WHERE task_name LIKE 'Generic Task %' AND task_id > 100;
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_members;
UPDATE users SET access_level = 2 WHERE department_code = 'DEV';
UPDATE projects SET status = 'ARCHIVED' WHERE end_date < CURRENT_DATE - INTERVAL '1 year';
UPDATE project_tasks SET is_completed = TRUE WHERE due_date < CURRENT_TIMESTAMP;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE is_active = TRUE;
COMMIT;