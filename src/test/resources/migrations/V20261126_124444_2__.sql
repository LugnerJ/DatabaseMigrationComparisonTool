DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.local');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@corp.local');
INSERT INTO projects (owner_id, name, budget) VALUES (1, 'Alpha', 10000.50);
INSERT INTO projects (owner_id, name, budget) VALUES (1, 'Beta', 50000.00);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Auth Module', 2, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Frontend API', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'UI Components', 3, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Integration Tests', 2, 25);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 3, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Audit', 1, 30);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Contributor');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];

INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 'temp3@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 'temp4@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 'temp5@test.com');

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task A', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task B', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task C', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task D', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task E', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task F', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task G', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task H', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task I', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task J', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task K', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task L', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task M', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task N', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task O', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task P', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task Q', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task R', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task S', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task T', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task U', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task V', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task W', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task X', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task Y', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task Z', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task AA', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task BB', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task CC', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task DD', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task EE', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task FF', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task GG', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task HH', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task II', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task JJ', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task KK', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task LL', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task MM', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task NN', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task OO', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task PP', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task QQ', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task RR', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task SS', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task TT', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task UU', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task VV', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task WW', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task XX', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task YY', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task ZZ', 1)