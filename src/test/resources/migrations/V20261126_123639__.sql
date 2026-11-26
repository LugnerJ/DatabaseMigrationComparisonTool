DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2),
    location_id INT,
    manager_name VARCHAR(100)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    role VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_enabled BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    office_room VARCHAR(10)
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id),
    department_id INT REFERENCES departments(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20),
    level INT DEFAULT 1,
    performance_score FLOAT,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    status VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    owner_id INT REFERENCES users(id),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    priority_level VARCHAR(20),
    tags TEXT[],
    category VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    user_id INT REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    reply_to_id INT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT,
    active_assignment BOOLEAN DEFAULT TRUE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE team_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE team_members TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;

INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 1000000.00, 'Jane Doe');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Sales', 'SAL', 500000.00, 'John Smith');
INSERT INTO users (username, email, full_name, department_id, role) VALUES ('admin', 'admin@corp.com', 'Admin User', 1, 'ADMIN');
INSERT INTO projects (title, description, status, project_code) VALUES ('Migration Alpha', 'System database migration', 'IN_PROGRESS', 'MIG-001');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level) VALUES (1, 'Initialize DB', 1, 'HIGH');