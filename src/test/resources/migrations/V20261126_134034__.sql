DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    priority INT,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_description TEXT,
    due_date DATE,
    completion_percentage INT DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO projects (project_name, start_date, dept_id, priority) VALUES ('Migration Project', '2024-01-01', 1, 1);
INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@corp.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_two', 'dev2@corp.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('analyst_one', 'ana1@corp.com', 'analyst');
INSERT INTO users (username, email, role) VALUES ('manager_one', 'man1@corp.com', 'manager');
INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id) VALUES (1, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, is_critical) VALUES (1, 2, 'Setup', '2024-03-15', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, is_critical) VALUES (1, 3, 'Validate', '2024-03-20', FALSE);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE dept_id = 1;

INSERT INTO users (username, email, role) VALUES ('temp1', 't1@test.com', 'temp');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'temp1'), 'Task 8');
DELETE FROM project_tasks WHERE assigned_to = (SELECT user_id FROM users WHERE username = 'temp1');
DELETE FROM users WHERE username = 'temp1';

SELECT count(*) FROM users;
SELECT count(*) FROM project_tasks;

INSERT INTO users (username, email, role) VALUES ('user_a', 'ua@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_b', 'ub@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_c', 'uc@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_d', 'ud@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_e', 'ue@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_f', 'uf@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_g', 'ug@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_h', 'uh@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_i', 'ui@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_j', 'uj@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_k', 'uk@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_l', 'ul@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_m', 'um@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_n', 'un@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_o', 'uo@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_p', 'up@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_q', 'uq@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_r', 'ur@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_s', 'us@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_t', 'ut@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_u', 'uu@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_v', 'uv@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_w', 'uw@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_x', 'ux@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_y', 'uy@corp.com', 'user');
INSERT INTO users (username, email, role) VALUES ('user_z', 'uz@corp.com', 'user');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_a'), 'Cleanup');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_b'), 'Setup');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_c'), 'Design');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_d'), 'Draft');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_e'), 'Review');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_f'), 'Refactor');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_g'), 'Optimize');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_h'), 'Deploy');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_i'), 'Test');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_j'), 'Document');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_k'), 'Finalize');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_l'), 'Archive');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_m'), 'Backup');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_n'), 'Sync');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_o'), 'Audit');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_p'), 'Patch');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_q'), 'Fix');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_r'), 'Review Logs');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_s'), 'Alert');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_t'), 'Metrics');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_u'), 'Scaling');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_v'), 'Load Test');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_w'), 'Security');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_x'), 'Compliance');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_y'), 'Integrate');
INSERT INTO project_tasks (project_id, assigned_to, task_description) VALUES (1, (SELECT user_id FROM users WHERE username = 'user_z'), 'Monitor')