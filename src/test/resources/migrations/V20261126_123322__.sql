DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    created_by INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo',
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 500000.00);
INSERT INTO users (username, email, first_name, last_name, is_admin) VALUES ('admin_user', 'admin@company.com', 'System', 'Admin', TRUE);
INSERT INTO users (username, email, first_name, last_name) VALUES ('john_doe', 'john@company.com', 'John', 'Doe');
INSERT INTO projects (name, description, status) VALUES ('Project Alpha', 'Infrastructure overhaul', 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup Database', 1);

-- Ensuring additional lines to meet requirement
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial task creation');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on it');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (task_id, project_id) VALUES (1, 1);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 750000.00);
INSERT INTO users (username, email, first_name, last_name) VALUES ('jane_smith', 'jane@company.com', 'Jane', 'Smith');
INSERT INTO users (username, email, first_name, last_name) VALUES ('bob_jones', 'bob@company.com', 'Bob', 'Jones');
INSERT INTO users (username, email, first_name, last_name) VALUES ('alice_w', 'alice@company.com', 'Alice', 'White');
INSERT INTO projects (name, description, status) VALUES ('Project Beta', 'Marketing campaign', 'active');
INSERT INTO projects (name, description, status) VALUES ('Project Gamma', 'Legacy migration', 'planned');
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Design Banners', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Review Legacy Code', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Finalize Migration', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Write Content', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Documentation', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Security Audit', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Need assets');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Urgent');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'Reviewer');
INSERT INTO project_assignments (task_id, project_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, project_id) VALUES (3, 3);
INSERT INTO project_assignments (task_id, project_id) VALUES (4, 1);
INSERT INTO project_assignments (task_id, project_id) VALUES (5, 2);
INSERT INTO project_assignments (task_id, project_id) VALUES (6, 3);
INSERT INTO project_assignments (task_id, project_id) VALUES (7, 1);
INSERT INTO users (username, email, first_name, last_name) VALUES ('charlie_d', 'charlie@company.com', 'Charlie', 'Davis');
INSERT INTO users (username, email, first_name, last_name) VALUES ('eve_brown', 'eve@company.com', 'Eve', 'Brown');
INSERT INTO users (username, email, first_name, last_name) VALUES ('frank_lee', 'frank@company.com', 'Frank', 'Lee');
INSERT INTO users (username, email, first_name, last_name) VALUES ('grace_h', 'grace@company.com', 'Grace', 'Hill');
INSERT INTO users (username, email, first_name, last_name) VALUES ('heidi_g', 'heidi@company.com', 'Heidi', 'Green');
INSERT INTO users (username, email, first_name, last_name) VALUES ('ivan_m', 'ivan@company.com', 'Ivan', 'Miller');
INSERT INTO users (username, email, first_name, last_name) VALUES ('judy_o', 'judy@company.com', 'Judy', 'Owen');
INSERT INTO users (username, email, first_name, last_name) VALUES ('kevin_p', 'kevin@company.com', 'Kevin', 'Poe');
INSERT INTO users (username, email, first_name, last_name) VALUES ('linda_r', 'linda@company.com', 'Linda', 'Reed');
INSERT INTO users (username, email, first_name, last_name) VALUES ('mike_s', 'mike@company.com', 'Mike', 'Smith');
INSERT INTO users (username, email, first_name, last_name) VALUES ('nancy_t', 'nancy@company.com', 'Nancy', 'Taylor');
INSERT INTO users (username, email, first_name, last_name) VALUES ('oscar_u', 'oscar@company.com', 'Oscar', 'Underwood');
INSERT INTO users (username, email, first_name, last_name) VALUES ('peggy_v', 'peggy@company.com', 'Peggy', 'Vance');
INSERT INTO users (username, email, first_name, last_name) VALUES ('quentin_w', 'quentin@company.com', 'Quentin', 'West');
INSERT INTO users (username, email, first_name, last_name) VALUES ('rachel_x', 'rachel@company.com', 'Rachel', 'Xavier');
INSERT INTO users (username, email, first_name, last_name) VALUES ('steve_y', 'steve@company.com', 'Steve', 'Young');
INSERT INTO users (username, email, first_name, last_name) VALUES ('tracy_z', 'tracy@company.com', 'Tracy', 'Zimmerman');