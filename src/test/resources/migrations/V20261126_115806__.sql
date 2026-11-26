DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role TEXT DEFAULT 'staff'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

GRANT SELECT ON projects TO team_member;
GRANT SELECT, UPDATE ON project_tasks TO team_member;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@company.com', 'developer');

INSERT INTO projects (name, description, budget, start_date, status) 
VALUES ('Alpha Project', 'Core infrastructure migration', 50000.00, '2023-01-01', 'active');

INSERT INTO projects (name, description, budget, start_date, status) 
VALUES ('Beta Project', 'Frontend redesign', 25000.00, '2023-06-01', 'planning');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) 
VALUES (1, 'Setup Database', 1, 20, 2);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) 
VALUES (1, 'Write Documentation', 3, 10, 2);

INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN status TEXT DEFAULT 'open';

COMMENT ON TABLE users IS 'Table for storing system users';
COMMENT ON TABLE projects IS 'Table for storing project metadata';
COMMENT ON TABLE project_tasks IS 'Table for storing task assignments';

INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 'temp3@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 'temp4@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 'temp5@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_6', 'temp6@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_7', 'temp7@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_8', 'temp8@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_9', 'temp9@test.com');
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