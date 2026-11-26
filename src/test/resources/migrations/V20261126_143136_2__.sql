DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(50),
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON users TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_id UUID;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;

INSERT INTO users (username, email, department_code) VALUES ('admin_sys', 'admin@corp.internal', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 10000.00, 'PLANNING');
INSERT INTO project_tasks (task_name, priority) VALUES ('Init Schema', 1);
INSERT INTO task_comments (content) VALUES ('Initial setup completed');
INSERT INTO project_assignments (role_description) VALUES ('Lead Developer');

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO users (username, email, department_code) VALUES ('test_user_1', 'test1@corp.internal', 'HR');
INSERT INTO users (username, email, department_code) VALUES ('test_user_2', 'test2@corp.internal', 'FIN');
INSERT INTO users (username, email, department_code) VALUES ('test_user_3', 'test3@corp.internal', 'ENG');
INSERT INTO users (username, email, department_code) VALUES ('test_user_4', 'test4@corp.internal', 'SALES');
INSERT INTO users (username, email, department_code) VALUES ('test_user_5', 'test5@corp.internal', 'MKT');

UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET completed = TRUE WHERE priority = 1;

ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER DEFAULT 1;

INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 5000.00, 'DRAFT');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Project', 20000.00, 'DRAFT');

UPDATE projects SET manager_email = 'mgr@corp.internal' WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE task_comments SET reaction_count = 10 WHERE comment_id = 1;

ALTER TABLE users RENAME TO system_users;
ALTER TABLE system_users RENAME COLUMN username TO login_name;
ALTER TABLE system_users RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME TO enterprise_projects;
ALTER TABLE enterprise_projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME TO task_list;
ALTER TABLE task_list RENAME COLUMN task_name TO summary;
ALTER TABLE task_comments RENAME TO feedback_logs;
ALTER TABLE feedback_logs RENAME COLUMN content TO body;
ALTER TABLE project_assignments RENAME TO staff_allocation;
ALTER TABLE staff_allocation RENAME COLUMN role_description TO job_title;

ALTER TABLE system_users ADD COLUMN temporary_login_token VARCHAR(100);
ALTER TABLE system_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_question_id INTEGER;
ALTER TABLE enterprise_projects ADD COLUMN classification_code CHAR(3);
ALTER TABLE enterprise_projects ADD COLUMN creation_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE enterprise_projects ADD COLUMN modification_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE enterprise_projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE enterprise_projects ADD COLUMN owner_department VARCHAR(50);

INSERT INTO enterprise_projects (title, budget, status) VALUES ('Delta Migration', 1500.00, 'NEW');
INSERT INTO enterprise_projects (title, budget, status) VALUES ('Epsilon Review', 2500.00, 'NEW');
INSERT INTO enterprise_projects (title, budget, status) VALUES ('Zeta Research', 3500.00, 'NEW');

UPDATE enterprise_projects SET classification_code = 'PUB' WHERE budget < 2000;
UPDATE enterprise_projects SET classification_code = 'SEC' WHERE budget >= 2000;

ALTER TABLE task_list ADD COLUMN created_by INTEGER;
ALTER TABLE task_list ADD COLUMN updated_by INTEGER;
ALTER TABLE task_list ADD COLUMN category_id INTEGER;
ALTER TABLE task_list ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_list ADD COLUMN recurrence_rule TEXT;

CREATE TABLE category_definitions (
    cat_id SERIAL PRIMARY KEY,
    cat_name VARCHAR(100)
);

INSERT INTO category_definitions (cat_name) VALUES ('General');
INSERT INTO category_definitions (cat_name) VALUES ('Infrastructure');
INSERT INTO category_definitions (cat_name) VALUES ('Development');
INSERT INTO category_definitions (cat_name) VALUES ('Design');

UPDATE task_list SET category_id = 1 WHERE summary LIKE '%Init%';

ALTER TABLE feedback_logs ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE feedback_logs ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE feedback_logs ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE feedback_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE feedback_logs ADD COLUMN session_id VARCHAR(128);

ALTER TABLE staff_allocation ADD COLUMN end_date DATE;
ALTER TABLE staff_allocation ADD COLUMN work_load_percentage INTEGER DEFAULT 100;
ALTER TABLE staff_allocation ADD COLUMN report_to_manager_id INTEGER;
ALTER TABLE staff_allocation ADD COLUMN vacation_balance INTEGER DEFAULT 0;
ALTER TABLE staff_allocation ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

UPDATE staff_allocation SET work_load_percentage = 50 WHERE job_title = 'Lead Developer';

COMMIT;