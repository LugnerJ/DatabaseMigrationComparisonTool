DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    progress_percentage INTEGER DEFAULT 0
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_read;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev_lead', 'lead@sys.local', 'Lead Developer');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Cloud Migration', 50000.00, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Engineer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, progress_percentage) VALUES (1, 2, 'Setup Cluster', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, progress_percentage) VALUES (1, 2, 'Configure Firewall', 2, 0);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;

INSERT INTO users (username, email) VALUES ('temp_user_01', 'temp01@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_02', 'temp02@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_03', 'temp03@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_04', 'temp04@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_05', 'temp05@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_06', 'temp06@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_07', 'temp07@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_08', 'temp08@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_09', 'temp09@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_10', 'temp10@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_11', 'temp11@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_12', 'temp12@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_13', 'temp13@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_14', 'temp14@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_15', 'temp15@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_16', 'temp16@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_17', 'temp17@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_18', 'temp18@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_19', 'temp19@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_20', 'temp20@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_21', 'temp21@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_22', 'temp22@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_23', 'temp23@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_24', 'temp24@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_25', 'temp25@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_26', 'temp26@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_27', 'temp27@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_28', 'temp28@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_29', 'temp29@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_30', 'temp30@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_31', 'temp31@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_32', 'temp32@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_33', 'temp33@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_34', 'temp34@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_35', 'temp35@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_36', 'temp36@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_37', 'temp37@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_38', 'temp38@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_39', 'temp39@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_40', 'temp40@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_41', 'temp41@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_42', 'temp42@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_43', 'temp43@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_44', 'temp44@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_45', 'temp45@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_46', 'temp46@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_47', 'temp47@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_48', 'temp48@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_49', 'temp49@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_50', 'temp50@test.com')