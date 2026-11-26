DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_assignment VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(300) NOT NULL,
    priority_level INTEGER DEFAULT 3,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users_system(user_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    worker_id INTEGER REFERENCES users_system(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_start DATE DEFAULT CURRENT_DATE,
    assignment_end DATE
);

INSERT INTO users_system (username, email, access_level, department_code) VALUES ('admin_user', 'admin@corp.com', 10, 'IT');
INSERT INTO users_system (username, email, access_level, department_code) VALUES ('dev_user', 'dev@corp.com', 5, 'DEV');
INSERT INTO users_system (username, email, access_level, department_code) VALUES ('analyst_user', 'analyst@corp.com', 3, 'DATA');

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Alpha Project', '2023-01-01', 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Beta Project', '2023-06-01', 75000.00, 'planned');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Gamma Project', '2023-12-01', 120000.00, 'in-progress');

INSERT INTO project_tasks (project_id, task_title, priority_level, assigned_to) VALUES (1, 'Initial Setup', 1, 2);
INSERT INTO project_tasks (project_id, task_title, priority_level, assigned_to) VALUES (1, 'Documentation', 2, 2);
INSERT INTO project_tasks (project_id, task_title, priority_level, assigned_to) VALUES (2, 'Design Phase', 1, 3);
INSERT INTO project_tasks (project_id, task_title, priority_level, assigned_to) VALUES (3, 'Testing', 1, 2);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the alpha build');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Setup completed successfully');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Documentation needs update');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Design mockups ready');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Testing in progress');

GRANT SELECT ON users_system TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE users_system ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users_system ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users_system ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(200);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE users_system ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;