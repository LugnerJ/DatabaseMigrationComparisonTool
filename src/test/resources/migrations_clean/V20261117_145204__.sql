DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_assignee;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'pending',
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action VARCHAR(50),
    performed_by INTEGER REFERENCES users(user_id),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_assignee WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON projects TO task_assignee;
GRANT SELECT, UPDATE(actual_hours, status) ON tasks TO task_assignee;
GRANT SELECT ON project_members TO task_assignee;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('manager', 'manager@sys.local', 'Project Manager');
INSERT INTO users (username, email, bio) VALUES ('worker', 'worker@sys.local', 'Task Contributor');

INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Alpha', 'Core infrastructure', 50000.00, 'active', 2);
INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Beta', 'Client portal', 25000.00, 'planned', 2);

INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Database Migration', 10, 3);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Load Balancer Setup', 5, 3);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (2, 'Frontend Mockups', 20, 3);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (2, 'API Documentation', 8, 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Designer');

INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, old_value, new_value) VALUES ('project', 1, 'create', 2, NULL, 'Alpha Project Created');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, old_value, new_value) VALUES ('task', 1, 'create', 2, NULL, 'Task 1 Assigned');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, old_value, new_value) VALUES ('task', 2, 'create', 2, NULL, 'Task 2 Assigned');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, old_value, new_value) VALUES ('task', 3, 'create', 2, NULL, 'Task 3 Assigned');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

CREATE VIEW active_tasks AS SELECT * FROM tasks WHERE status != 'completed';
CREATE VIEW managed_projects AS SELECT * FROM projects WHERE status = 'active';
CREATE VIEW user_workload AS SELECT assigned_to, count(*) as task_count FROM tasks GROUP BY assigned_to;
CREATE VIEW audit_history AS SELECT * FROM audit_logs ORDER BY change_timestamp DESC;
CREATE VIEW recent_activities AS SELECT * FROM audit_logs LIMIT 10;
CREATE VIEW high_budget_projects AS SELECT * FROM projects WHERE budget > 40000;
CREATE VIEW pending_tasks AS SELECT * FROM tasks WHERE status = 'pending';
CREATE VIEW project_stats AS SELECT project_id, sum(estimated_hours) as total_est FROM tasks GROUP BY project_id;
CREATE VIEW user_profiles AS SELECT username, email, bio FROM users;
CREATE VIEW project_member_counts AS SELECT project_id, count(*) as member_count FROM project_members GROUP BY project_id;
CREATE VIEW completed_projects AS SELECT * FROM projects WHERE status = 'completed';
CREATE VIEW late_tasks AS SELECT * FROM tasks WHERE due_date < CURRENT_TIMESTAMP AND status != 'completed';
CREATE VIEW upcoming_tasks AS SELECT * FROM tasks WHERE due_date > CURRENT_TIMESTAMP;
CREATE VIEW staff_list AS SELECT username, email FROM users;
CREATE VIEW system_health AS SELECT count(*) as total_users FROM users;