DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT,
    department_id INTEGER,
    access_level INTEGER DEFAULT 1,
    preferences TEXT
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    reporting_to INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER,
    internal_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    dependency_task_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON team_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Alpha', 'Active', 50000.00);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Initial setup', 'Planned', 10.5);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Database schema build', 'Planned', 20.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('User role assignment', 'Planned', 5.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Permissions check', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Index optimization', 'Planned', 8.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Documentation', 'Planned', 12.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Backup procedure', 'Planned', 4.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Performance test', 'Planned', 15.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Security audit', 'Planned', 10.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Logging implementation', 'Planned', 6.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Unit testing', 'Planned', 20.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Integration testing', 'Planned', 25.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Deployment script', 'Planned', 3.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Environment variable setup', 'Planned', 1.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Cache configuration', 'Planned', 5.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Queue system', 'Planned', 8.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Error handling', 'Planned', 7.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Data validation', 'Planned', 4.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Input sanitization', 'Planned', 3.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Compliance review', 'Planned', 10.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('API documentation', 'Planned', 12.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Monitoring setup', 'Planned', 9.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Alerting service', 'Planned', 5.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Health checks', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Data migration', 'Planned', 30.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Clean up old records', 'Planned', 4.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Refactoring query', 'Planned', 6.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Update dependencies', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Version control', 'Planned', 1.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Commit history review', 'Planned', 3.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Release note generation', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Stakeholder demo', 'Planned', 4.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Final sign-off', 'Planned', 1.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Deployment planning', 'Planned', 5.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Rollback strategy', 'Planned', 4.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Post-migration support', 'Planned', 20.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('User training', 'Planned', 10.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('System scaling', 'Planned', 15.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Load balancer check', 'Planned', 3.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Firewall update', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Certificate renewal', 'Planned', 1.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Audit log export', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Cost estimation', 'Planned', 3.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Project closure', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Survey creation', 'Planned', 4.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Feedback analysis', 'Planned', 5.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Best practices review', 'Planned', 8.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Mentoring session', 'Planned', 2.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Knowledge transfer', 'Planned', 6.0);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Asset inventory', 'Planned', 4.0);