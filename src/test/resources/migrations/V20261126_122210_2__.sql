DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    failed_attempts INT DEFAULT 0,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES app_users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    metadata_info TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES app_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50),
    priority VARCHAR(20),
    difficulty_level INT,
    dependency_task_id INT REFERENCES project_tasks(task_id),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE app_users, user_profiles, projects, project_members, project_tasks TO app_admin;
GRANT SELECT ON TABLE app_users, user_profiles, projects, project_members, project_tasks TO app_reader;

INSERT INTO app_users (username, email, password_hash) VALUES ('admin_user', 'admin@example.com', 'hash_val_1');
INSERT INTO app_users (username, email, password_hash) VALUES ('read_user', 'reader@example.com', 'hash_val_2');

INSERT INTO projects (owner_id, project_name, status, priority) VALUES (1, 'Alpha Project', 'active', 1);
INSERT INTO projects (owner_id, project_name, status, priority) VALUES (1, 'Beta Project', 'pending', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Initial Setup', 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 2, 'Documentation', 'todo');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (2, 1, 'Requirement Analysis', 'todo');

INSERT INTO user_profiles (user_id, first_name, last_name, city) VALUES (1, 'John', 'Doe', 'New York');
INSERT INTO user_profiles (user_id, first_name, last_name, city) VALUES (2, 'Jane', 'Smith', 'London');

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 10000.00 WHERE project_name = 'Alpha Project';

INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 1, 'Lead', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 2, 'Contributor', FALSE);

COMMIT;