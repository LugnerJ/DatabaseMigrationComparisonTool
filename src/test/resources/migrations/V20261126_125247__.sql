DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department VARCHAR(100),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    lead_id INTEGER REFERENCES users(user_id),
    established_date DATE,
    budget_allocation DECIMAL(12, 2)
);

CREATE TABLE team_members (
    membership_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE,
    role_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    description TEXT,
    difficulty_rating INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contribution_score INTEGER
);

GRANT SELECT, INSERT, UPDATE ON users, teams, team_members, projects, tasks, task_comments, project_assignments TO project_manager;
GRANT SELECT, INSERT ON tasks, task_comments, project_assignments TO developer_user;

INSERT INTO users (username, email, department) VALUES ('admin', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('dev1', 'dev1@corp.com', 'Dev');
INSERT INTO teams (team_name, budget_allocation) VALUES ('Core Dev', 50000.00);
INSERT INTO projects (project_name, status, priority) VALUES ('Migration Project', 'IN_PROGRESS', 1);
INSERT INTO tasks (title, difficulty_rating) VALUES ('Schema Init', 5);
INSERT INTO task_comments (comment_body) VALUES ('Starting work');
INSERT INTO project_assignments (contribution_score) VALUES (10);
INSERT INTO team_members (role_title) VALUES ('Lead Engineer');
INSERT INTO users (username, email) VALUES ('user3', 'user3@test.com');
INSERT INTO users (username, email) VALUES ('user4', 'user4@test.com');
INSERT INTO users (username, email) VALUES ('user5', 'user5@test.com');
INSERT INTO users (username, email) VALUES ('user6', 'user6@test.com');
INSERT INTO users (username, email) VALUES ('user7', 'user7@test.com');
INSERT INTO users (username, email) VALUES ('user8', 'user8@test.com');
INSERT INTO users (username, email) VALUES ('user9', 'user9@test.com');
INSERT INTO users (username, email) VALUES ('user10', 'user10@test.com');
INSERT INTO users (username, email) VALUES ('user11', 'user11@test.com');
INSERT INTO users (username, email) VALUES ('user12', 'user12@test.com');
INSERT INTO users (username, email) VALUES ('user13', 'user13@test.com');
INSERT INTO users (username, email) VALUES ('user14', 'user14@test.com');
INSERT INTO users (username, email) VALUES ('user15', 'user15@test.com');
INSERT INTO users (username, email) VALUES ('user16', 'user16@test.com');
INSERT INTO users (username, email) VALUES ('user17', 'user17@test.com');
INSERT INTO users (username, email) VALUES ('user18', 'user18@test.com');
INSERT INTO users (username, email) VALUES ('user19', 'user19@test.com');
INSERT INTO users (username, email) VALUES ('user20', 'user20@test.com');
INSERT INTO users (username, email) VALUES ('user21', 'user21@test.com');
INSERT INTO users (username, email) VALUES ('user22', 'user22@test.com');
INSERT INTO users (username, email) VALUES ('user23', 'user23@test.com');
INSERT INTO users (username, email) VALUES ('user24', 'user24@test.com');
INSERT INTO users (username, email) VALUES ('user25', 'user25@test.com');
INSERT INTO users (username, email) VALUES ('user26', 'user26@test.com');
INSERT INTO users (username, email) VALUES ('user27', 'user27@test.com');
INSERT INTO users (username, email) VALUES ('user28', 'user28@test.com');
INSERT INTO users (username, email) VALUES ('user29', 'user29@test.com');
INSERT INTO users (username, email) VALUES ('user30', 'user30@test.com');
INSERT INTO users (username, email) VALUES ('user31', 'user31@test.com');
INSERT INTO users (username, email) VALUES ('user32', 'user32@test.com');
INSERT INTO users (username, email) VALUES ('user33', 'user33@test.com');
INSERT INTO users (username, email) VALUES ('user34', 'user34@test.com');
INSERT INTO users (username, email) VALUES ('user35', 'user35@test.com');
INSERT INTO users (username, email) VALUES ('user36', 'user36@test.com');
INSERT INTO users (username, email) VALUES ('user37', 'user37@test.com');
INSERT INTO users (username, email) VALUES ('user38', 'user38@test.com');
INSERT INTO users (username, email) VALUES ('user39', 'user39@test.com');
INSERT INTO users (username, email) VALUES ('user40', 'user40@test.com');
INSERT INTO users (username, email) VALUES ('user41', 'user41@test.com');
INSERT INTO users (username, email) VALUES ('user42', 'user42@test.com');
INSERT INTO users (username, email) VALUES ('user43', 'user43@test.com');
INSERT INTO users (username, email) VALUES ('user44', 'user44@test.com');
INSERT INTO users (username, email) VALUES ('user45', 'user45@test.com');
INSERT INTO users (username, email) VALUES ('user46', 'user46@test.com');
INSERT INTO users (username, email) VALUES ('user47', 'user47@test.com');
INSERT INTO users (username, email) VALUES ('user48', 'user48@test.com');
INSERT INTO users (username, email) VALUES ('user49', 'user49@test.com');
INSERT INTO users (username, email) VALUES ('user50', 'user50@test.com')