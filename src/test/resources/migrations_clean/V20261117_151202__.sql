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
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(10)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_type VARCHAR(50),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN profile_bio TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 50000.00);
INSERT INTO tasks (title, status, priority) VALUES ('Initial Setup', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Data Migration', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Validation', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Final Report', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Backup', 'CLOSED', 4);
INSERT INTO tasks (title, status, priority) VALUES ('Cleanup', 'OPEN', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Testing', 'IN_PROGRESS', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Security Audit', 'PENDING', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Optimization', 'OPEN', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Documentation', 'IN_PROGRESS', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Deployment', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Training', 'PENDING', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Support', 'OPEN', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Monitoring', 'IN_PROGRESS', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Scaling', 'PENDING', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Refactoring', 'OPEN', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Patching', 'IN_PROGRESS', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Logging', 'OPEN', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Caching', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Indexing', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Querying', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Analysis', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Reporting', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Archiving', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Purging', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Syncing', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Provisioning', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Verification', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Approval', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Release', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Rollback', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Snapshot', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Recovery', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Migration', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Integration', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('API Development', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('UI Design', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('UX Review', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Accessibility Check', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Performance Tuning', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Security Patch', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Quality Assurance', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('User Feedback', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Bug Fixing', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Feature Request', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Infrastructure Update', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Code Review', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Peer Programming', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Standup Meeting', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Sprint Planning', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Retrospective', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Daily Scrums', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Backlog Grooming', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Task Prioritization', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Capacity Planning', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Risk Assessment', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Resource Allocation', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Stakeholder Meeting', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Client Presentation', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Requirement Gathering', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Scope Definition', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Project Charter', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Feasibility Study', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Cost Estimation', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Timeline Creation', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Workflow Design', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Architecture Setup', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Database Schema', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Data Modeling', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Network Config', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Server Setup', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Containerization', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('CI/CD Pipeline', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Environment Setup', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Version Control', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Branching Strategy', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Merging Policy', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Dependency Audit', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('License Compliance', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Vulnerability Scan', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Penetration Test', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Data Encryption', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Auth Implementation', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('API Authentication', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('JWT Management', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Session Handling', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Role Based Access', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Audit Logging', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Error Tracking', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Performance Monitoring', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Resource Scaling', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Load Balancing', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Cache Invalidation', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Database Replication', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Sharding Strategy', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Backup Automation', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Disaster Recovery', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('System Health Check', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Automated Cleanup', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('End of Sprint', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Final Review', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Handover Session', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Closing Report', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Feedback Loop', 'OPEN', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Maintenance Schedule', 'IN_PROGRESS', 2);
INSERT INTO tasks (title, status, priority) VALUES ('Future Roadmap', 'PENDING', 3);
INSERT INTO tasks (title, status, priority) VALUES ('Project Closure', 'OPEN', 1);
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (1, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (1, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (2, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (2, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (3, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (3, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (4, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (4, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (5, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (5, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (6, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (6, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (7, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (7, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (8, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (8, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (9, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (9, 'UPDATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (10, 'CREATED', 'admin');
INSERT INTO task_history (task_id, change_type, changed_by) VALUES (10, 'UPDATED', 'admin')