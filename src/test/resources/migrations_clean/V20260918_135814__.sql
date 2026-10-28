DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    location_code VARCHAR(10)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    salary INTEGER,
    employee_id UUID DEFAULT gen_random_uuid(),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(512),
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    phone_number VARCHAR(30)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0,
    budget_limit NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(20),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'todo',
    complexity INTEGER,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_by INTEGER REFERENCES users(id),
    note VARCHAR(500),
    effective_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;

GRANT SELECT ON TABLE departments TO junior_dev;
GRANT SELECT ON TABLE projects TO junior_dev;
GRANT SELECT ON TABLE tasks TO junior_dev;
GRANT SELECT, INSERT ON TABLE task_comments TO junior_dev;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_verification_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_id INTEGER;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS social_linkedin VARCHAR(255);
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS social_github VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(512);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('HR', 100000.00);
INSERT INTO users (username, email, password_hash, role) VALUES ('admin', 'admin@corp.com', 'hash', 'admin'), ('dev1', 'dev1@corp.com', 'hash', 'developer');
INSERT INTO projects (title, owner_id) VALUES ('Core Migration', 1), ('UI Overhaul', 2);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Database Refactor', 'in_progress'), (1, 'Fix API', 'todo');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial analysis completed');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'admin'), (2, 2, 'member');
INSERT INTO project_assignments (project_id, assigned_by, note) VALUES (1, 1, 'Urgent allocation');
INSERT INTO profiles (user_id, first_name) VALUES (1, 'System'), (2, 'John');