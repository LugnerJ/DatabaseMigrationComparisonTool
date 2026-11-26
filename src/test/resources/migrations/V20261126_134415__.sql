DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    manager_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours DECIMAL(10, 2),
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE
);

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_app;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO departments (name, budget, description) VALUES ('Engineering', 500000.00, 'Core development team');
INSERT INTO departments (name, budget, description) VALUES ('Marketing', 200000.00, 'Global marketing and outreach');
INSERT INTO users (username, email, department_id, bio) VALUES ('admin_user', 'admin@example.com', 1, 'System Administrator');
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_one', 'dev1@example.com', 1, 'Backend Developer');
INSERT INTO projects (title, description, start_date, owner_id) VALUES ('Database Migration', 'Migrating systems to new schema', '2023-10-01', 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 10.5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Table Setup', 2, 5.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Permission Review', 3, 2.0);

INSERT INTO departments (name, budget, description) VALUES ('Sales', 150000.00, 'Direct sales team');
INSERT INTO users (username, email, department_id, bio) VALUES ('sales_lead', 'lead@example.com', 3, 'Lead Sales Representative');
INSERT INTO projects (title, description, start_date, owner_id) VALUES ('Q4 Targets', 'Quarterly sales goals', '2023-10-01', 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Lead Generation', 1, 20.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Client Onboarding', 2, 15.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Contract Finalization', 3, 5.0);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE title = 'Database Migration';
UPDATE departments SET budget = budget + 5000.00 WHERE name = 'Engineering';

-- Dummy inserts to ensure complexity
INSERT INTO users (username, email, bio) VALUES ('user_a', 'a@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_b', 'b@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_c', 'c@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_d', 'd@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_e', 'e@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_f', 'f@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_g', 'g@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_h', 'h@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_i', 'i@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_j', 'j@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_k', 'k@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_l', 'l@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_m', 'm@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_n', 'n@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_o', 'o@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_p', 'p@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_q', 'q@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_r', 'r@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_s', 's@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_t', 't@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_u', 'u@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_v', 'v@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_w', 'w@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_x', 'x@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_y', 'y@example.com', 'Placeholder');
INSERT INTO users (username, email, bio) VALUES ('user_z', 'z@example.com', 'Placeholder');
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 1', '2023-01-01', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 2', '2023-01-02', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 3', '2023-01-03', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 4', '2023-01-04', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 5', '2023-01-05', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 6', '2023-01-06', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 7', '2023-01-07', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 8', '2023-01-08', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 9', '2023-01-09', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 10', '2023-01-10', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 11', '2023-01-11', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 12', '2023-01-12', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 13', '2023-01-13', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 14', '2023-01-14', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 15', '2023-01-15', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 16', '2023-01-16', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 17', '2023-01-17', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 18', '2023-01-18', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 19', '2023-01-19', 1);
INSERT INTO projects (title, start_date, owner_id) VALUES ('Project 20', '2023-01-20', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task 1', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task 2', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Task 3', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Task 4', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Task 5', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (6, 'Task 6', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (7, 'Task 7', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (8, 'Task 8', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (9, 'Task 9', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (10, 'Task 10', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (11, 'Task 11', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (12, 'Task 12', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (13, 'Task 13', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (14, 'Task 14', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (15, 'Task 15', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (16, 'Task 16', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (17, 'Task 17', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (18, 'Task 18', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (19, 'Task 19', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (20, 'Task 20', 5);
UPDATE users SET is_active = FALSE WHERE username LIKE 'user_%';
UPDATE projects SET end_date = start_date + INTERVAL '30 days' WHERE title LIKE 'Project%';
UPDATE project_tasks SET estimated_hours = 8.0 WHERE title LIKE 'Task%';
UPDATE projects SET status = 'completed' WHERE status = 'planned';
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE departments SET budget = budget * 0.9 WHERE name = 'Sales';
UPDATE users SET bio = 'Updated bio' WHERE is_active = TRUE;
UPDATE projects SET priority_level = 1 WHERE title = 'Project 1';
UPDATE project_tasks SET is_completed = TRUE WHERE priority = 1;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE priority > 3;