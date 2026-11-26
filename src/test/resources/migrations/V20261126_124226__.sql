DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS project_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    owner_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES project_members(member_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON system_users TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_members TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;
GRANT SELECT ON task_comments TO project_analyst;
GRANT SELECT ON project_assignments TO project_analyst;

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN department VARCHAR(100);
ALTER TABLE system_users ADD COLUMN employee_rank INTEGER;
ALTER TABLE system_users ADD COLUMN home_directory VARCHAR(500);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN;

INSERT INTO system_users (username, email, department, employee_rank, office_location) VALUES ('admin_user', 'admin@corp.com', 'IT', 1, 'Building A');
INSERT INTO system_users (username, email, department, employee_rank, office_location) VALUES ('dev_lead', 'dev@corp.com', 'Development', 2, 'Building B');
INSERT INTO system_users (username, email, department, employee_rank, office_location) VALUES ('qa_tester', 'qa@corp.com', 'QA', 3, 'Building B');
INSERT INTO projects (project_name, budget, status_code, risk_rating, archive_flag) VALUES ('Apollo', 500000.00, 'ACTIVE', 1, FALSE);
INSERT INTO projects (project_name, budget, status_code, risk_rating, archive_flag) VALUES ('Zeus', 750000.00, 'PLANNING', 2, FALSE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Initial Setup', 1, TRUE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Database Migration', 2, TRUE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Frontend UI', 3, FALSE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('API Integration', 1, FALSE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Unit Testing', 2, FALSE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Performance Tuning', 3, FALSE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Security Audit', 1, TRUE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Deployment', 1, TRUE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('User Training', 3, FALSE);
INSERT INTO project_tasks (title, priority_level, milestone_flag) VALUES ('Final Cleanup', 2, FALSE);

UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = budget * 1.10 WHERE status_code = 'ACTIVE';
UPDATE project_tasks SET estimated_hours = 40 WHERE priority_level = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority_level = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE priority_level = 3;

DELETE FROM task_comments WHERE comment_text IS NULL;
DELETE FROM project_assignments WHERE hours_allocated < 0;