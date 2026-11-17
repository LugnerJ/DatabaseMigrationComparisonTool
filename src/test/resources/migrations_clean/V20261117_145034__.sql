DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_user;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    office_code VARCHAR(10),
    department_head VARCHAR(255),
    notes TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    profile_summary TEXT,
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    internal_id UUID
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20),
    tags TEXT[],
    repo_url VARCHAR(500),
    documentation_link VARCHAR(500)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    priority VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    completion_percentage INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_number INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);

ALTER TABLE users ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS security_answer TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS failed_login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN IF NOT EXISTS account_locked_until TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS bio TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_activity_log TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);

INSERT INTO departments (name, budget, location, office_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-01');
INSERT INTO departments (name, budget, location, office_code) VALUES ('Human Resources', 150000.00, 'Chicago', 'HR-01');
INSERT INTO departments (name, budget, location, office_code) VALUES ('Marketing', 250000.00, 'San Francisco', 'MKT-01');

INSERT INTO users (username, email, full_name, department_id, role) VALUES ('admin', 'admin@corp.com', 'Admin User', 1, 'Admin');
INSERT INTO users (username, email, full_name, department_id, role) VALUES ('jdoe', 'jdoe@corp.com', 'John Doe', 1, 'Developer');
INSERT INTO users (username, email, full_name, department_id, role) VALUES ('asmith', 'asmith@corp.com', 'Alice Smith', 2, 'Recruiter');

INSERT INTO projects (name, status, owner_id, budget_allocated, priority_level) VALUES ('Migration Project', 'Active', 1, 100000.00, 1);
INSERT INTO projects (name, status, owner_id, budget_allocated, priority_level) VALUES ('UI Refresh', 'Planning', 2, 50000.00, 2);

INSERT INTO tasks (project_id, title, status, assigned_to, priority, estimated_hours) VALUES (1, 'Schema Design', 'Done', 1, 'High', 20);
INSERT INTO tasks (project_id, title, status, assigned_to, priority, estimated_hours) VALUES (1, 'Data Import', 'In Progress', 2, 'High', 40);
INSERT INTO tasks (project_id, title, status, assigned_to, priority, estimated_hours) VALUES (2, 'Wireframes', 'Pending', 1, 'Medium', 15);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');