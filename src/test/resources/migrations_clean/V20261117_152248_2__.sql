DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    password_hash VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    role VARCHAR(50) DEFAULT 'employee'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by INT REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    change_description TEXT,
    changed_by INT REFERENCES users(user_id),
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_in_project VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_history TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE task_history TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;
INSERT INTO users (username, email, full_name, password_hash) VALUES ('admin', 'admin@sys.com', 'System Admin', 'hash1');
INSERT INTO projects (name, description, budget, status, created_by) VALUES ('Internal Migration', 'Large scale migration project', 50000.00, 'active', 1);
INSERT INTO tasks (project_id, title, priority, assigned_to, status, estimated_hours) VALUES (1, 'Schema design', 5, 1, 'in-progress', 40);
INSERT INTO tasks (project_id, title, priority, assigned_to, status, estimated_hours) VALUES (1, 'User roles', 3, 1, 'pending', 20);
INSERT INTO tasks (project_id, title, priority, assigned_to, status, estimated_hours) VALUES (1, 'Documentation', 1, 1, 'pending', 10);
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (1, 'Initial creation of task', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'This task is very high priority');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Progressing well');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Need to verify permissions first');
INSERT INTO tasks (project_id, title, priority, assigned_to, status, estimated_hours) VALUES (1, 'Final cleanup', 2, 1, 'pending', 5);
INSERT INTO tasks (project_id, title, priority, assigned_to, status, estimated_hours) VALUES (1, 'Testing', 4, 1, 'pending', 15);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (2, 'Moved to pending', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (3, 'Added initial comment', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'documentation started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'cleanup task added');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'testing environment set up');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (5, 'Assigned to lead', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (4, 'Created task', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (2, 'Role definition started', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Still working on it');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Almost there');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Will finish tomorrow');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for feedback');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Needs review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Testing phase beginning');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (1, 'Updated status to testing', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (1, 'Updated status to verified', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (2, 'Waiting for manager approval', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (3, 'Completed section 1', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (3, 'Completed section 2', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (5, 'Verified test cases', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (4, 'Scheduled for Monday', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (4, 'Rescheduled to Tuesday', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Rescheduling cleanup');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Test cases passed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Approval received');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (2, 'Approved by manager', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (5, 'Passed all checks', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'All checks passed');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (1, 'Task complete', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Final comment on this task');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (3, 'Documentation finished', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Finalizing doc');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Cleanup underway');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (4, 'Cleanup started', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (4, 'Cleanup finished', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Cleanup done');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Migration project closing');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (5, 'Closing task', 1)