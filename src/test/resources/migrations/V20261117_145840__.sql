DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    bio TEXT,
    preferences_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_system(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    budget_limit NUMERIC(18, 2),
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    body_content TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    status_label VARCHAR(50),
    effort_estimate INTEGER,
    actual_effort INTEGER,
    is_archived BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users_system(user_id),
    updated_by INTEGER REFERENCES users_system(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

INSERT INTO users_system (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, name, status, budget_limit) VALUES (1, 'Main Development', 'active', 50000.00);

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Setup Environment', 'Initial setup for project infrastructure', 'in-progress' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Database Migration', 'Applying complex schema changes', 'pending' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'UI Design', 'Wireframes and mockups', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Auth Implementation', 'Integrate OAuth flows', 'pending' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Testing', 'Unit and integration tests', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Deployment', 'CI/CD pipeline configuration', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Documentation', 'Writing API docs', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Security Review', 'Pentest preparation', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Logging Setup', 'Configure central logging', 'in-progress' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Caching Strategy', 'Redis implementation', 'pending' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Optimization', 'Performance tuning', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Feedback Loop', 'User acceptance testing', 'pending' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Final Polish', 'Theme consistency check', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Launch', 'Go-live event', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Cleanup', 'Remove temporary assets', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Archiving', 'Prepare project archive', 'planned' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Backup Verification', 'Test restore procedure', 'in-progress' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Monitoring', 'Configure alerts', 'pending' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Scaling Plan', 'Evaluate cloud capacity', 'pending' 
FROM projects WHERE name = 'Main Development';

INSERT INTO project_tasks (project_id, title, body_content, status_label) 
SELECT project_id, 'Cost Analysis', 'Monthly cloud spend forecast', 'pending' 
FROM projects WHERE name = 'Main Development'