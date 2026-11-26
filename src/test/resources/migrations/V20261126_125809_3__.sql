DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS resource_inventory;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(id),
    dept_name TEXT NOT NULL,
    dept_code VARCHAR(10) UNIQUE
);
CREATE TABLE system_users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES system_users(id),
    bio TEXT,
    phone_number TEXT,
    last_login TIMESTAMP
);
CREATE TABLE system_tasks (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES system_users(id),
    task_title TEXT NOT NULL,
    priority INTEGER DEFAULT 0,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(id),
    author_id INTEGER REFERENCES system_users(id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    user_id INTEGER REFERENCES system_users(id),
    task_id INTEGER REFERENCES system_tasks(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    PRIMARY KEY (user_id, task_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_id INTEGER,
    action_type TEXT,
    target_table TEXT,
    target_id INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE resource_inventory (
    resource_id SERIAL PRIMARY KEY,
    resource_name TEXT,
    quantity INTEGER,
    location_code TEXT,
    updated_at TIMESTAMP
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE resource_inventory TO app_admin;
GRANT SELECT ON TABLE organizations TO app_user;
GRANT SELECT ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE system_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_user;
GRANT SELECT ON TABLE project_assignments TO app_user;
INSERT INTO organizations (org_name) VALUES ('Tech Corp');
INSERT INTO departments (org_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO system_users (username, password_hash, email, dept_id) VALUES ('admin_user', 'hash1', 'admin@techcorp.com', 1);
INSERT INTO system_users (username, password_hash, email, dept_id) VALUES ('dev_one', 'hash2', 'dev1@techcorp.com', 1);
INSERT INTO system_tasks (owner_id, task_title, priority) VALUES (1, 'Initial Setup', 10);
INSERT INTO system_tasks (owner_id, task_title, priority) VALUES (2, 'Bug Fixing', 5);
INSERT INTO audit_logs (actor_id, action_type, target_table) VALUES (1, 'INSERT', 'organizations');
INSERT INTO audit_logs (actor_id, action_type, target_table) VALUES (1, 'INSERT', 'system_users');
INSERT INTO resource_inventory (resource_name, quantity, location_code) VALUES ('Laptop', 50, 'WH-01');
INSERT INTO resource_inventory (resource_name, quantity, location_code) VALUES ('Monitor', 100, 'WH-02');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting phase one');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Will address this next week');
INSERT INTO project_assignments (user_id, task_id, role_description) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (user_id, task_id, role_description) VALUES (2, 2, 'Lead');
UPDATE resource_inventory SET quantity = 49 WHERE resource_name = 'Laptop';
UPDATE system_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE system_users SET email = 'updated_admin@techcorp.com' WHERE username = 'admin_user';
UPDATE departments SET dept_name = 'Software Engineering' WHERE dept_code = 'ENG';
ALTER TABLE organizations ADD COLUMN region TEXT;
ALTER TABLE organizations ADD COLUMN budget NUMERIC;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE system_users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE resource_inventory ADD COLUMN purchase_date DATE;
ALTER TABLE resource_inventory ADD COLUMN supplier TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN est_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN actual_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE user_profiles ADD COLUMN street_address TEXT;
ALTER TABLE user_profiles ADD COLUMN city TEXT;
ALTER TABLE user_profiles ADD COLUMN postal_code TEXT;
ALTER TABLE system_tasks ADD COLUMN category TEXT;
ALTER TABLE system_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE organizations ALTER COLUMN org_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE system_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE system_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE resource_inventory ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE system_users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;