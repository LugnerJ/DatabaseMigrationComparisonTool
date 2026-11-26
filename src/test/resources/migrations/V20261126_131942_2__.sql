DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    description TEXT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20),
    hired_date DATE,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    notes TEXT
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    join_date DATE,
    primary_skill VARCHAR(100),
    performance_rating INTEGER,
    working_hours_per_week INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget DECIMAL(15, 2),
    department_owner INTEGER REFERENCES departments(id),
    client_name VARCHAR(255),
    is_urgent BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    repo_url VARCHAR(500)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_points INTEGER,
    effort_estimated INTERVAL,
    effort_actual INTERVAL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    sentiment_score NUMERIC(3, 2)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    allocation_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
ALTER TABLE users ADD COLUMN bio VARCHAR(1000);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
INSERT INTO departments (name, code, budget_allocation) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_allocation) VALUES ('Design', 'DSN', 200000.00);
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO projects (title, status, priority, budget) VALUES ('Migration Project', 'IN_PROGRESS', 1, 100000.00);
INSERT INTO tasks (title, description, complexity_points) VALUES ('Setup DB', 'Initialize schema', 5);
INSERT INTO task_comments (task_id, content) VALUES (1, 'Initial setup completed');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');