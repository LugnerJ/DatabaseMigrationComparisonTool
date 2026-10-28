DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
GRANT SELECT, INSERT, UPDATE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO application_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_membership_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO application_user;
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (project_name, description, budget, status, owner_id) VALUES ('Alpha', 'Core infrastructure', 50000.00, 'active', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Initial migration', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Second task setup', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Optimize queries', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Database hardening', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Add constraints', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Setup backups', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Audit logs', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Update docs', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Review code', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Deploy environment', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Monitor traffic', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Performance tune', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Fix minor bugs', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'User testing', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Final approval', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Production release', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Scale nodes', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Refactor legacy', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Update dependencies', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Setup dashboard', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Secure API', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Enable SSL', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Configure cache', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Setup logging', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Backup verification', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Load balancing', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Cloud migration', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'IAM management', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Network isolation', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Encryption at rest', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Threat modeling', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Incident response', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Access review', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Patch management', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Capacity planning', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Disaster recovery', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Automated testing', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Continuous delivery', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Infrastructure as code', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Container strategy', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Orchestration setup', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Service mesh', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Observability stack', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Tracing implementation', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Logging strategy', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Alerting rules', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Dashboards creation', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Capacity testing', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Availability testing', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Resiliency testing', 1)