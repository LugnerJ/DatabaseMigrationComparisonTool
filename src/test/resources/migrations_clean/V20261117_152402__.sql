DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_dev;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    preferences_data TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users_system(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department VARCHAR(100),
    priority_code VARCHAR(10),
    created_by VARCHAR(100),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    category VARCHAR(50),
    tags TEXT[],
    phase_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    is_private BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_dev;

INSERT INTO users_system (username, email, role_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO users_system (username, email, role_level) VALUES ('dev_user', 'dev@example.com', 5);
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Database Migration Project', 1, 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (task_title, project_id, assigned_to, estimated_hours) VALUES ('Write Migration SQL', 1, 2, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure all constraints are met');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Lead Developer');

ALTER TABLE users_system ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO users_system (username, email) VALUES ('temp_user_1', 't1@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_2', 't2@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_3', 't3@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_4', 't4@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_5', 't5@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_6', 't6@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_7', 't7@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_8', 't8@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_9', 't9@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_10', 't10@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_11', 't11@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_12', 't12@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_13', 't13@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_14', 't14@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_15', 't15@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_16', 't16@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_17', 't17@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_18', 't18@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_19', 't19@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_20', 't20@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_21', 't21@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_22', 't22@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_23', 't23@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_24', 't24@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_25', 't25@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_26', 't26@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_27', 't27@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_28', 't28@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_29', 't29@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_30', 't30@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_31', 't31@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_32', 't32@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_33', 't33@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_34', 't34@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_35', 't35@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_36', 't36@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_37', 't37@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_38', 't38@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_39', 't39@example.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_40', 't40@example.com');