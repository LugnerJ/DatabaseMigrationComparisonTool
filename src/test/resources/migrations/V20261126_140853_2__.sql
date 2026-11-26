DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    biography TEXT,
    preferred_theme VARCHAR(20) DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE,
    manager_id INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    assigned_to INT REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'todo',
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours FLOAT,
    actual_hours FLOAT DEFAULT 0.0,
    complexity_score INT DEFAULT 5,
    is_blocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    max_weekly_hours INT DEFAULT 40,
    notes TEXT,
    clearance_level INT DEFAULT 1
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT ON project_assignments TO developer;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(50)[];
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN primary_skill_tag VARCHAR(50);
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'Admin System');
INSERT INTO projects (project_name, project_code, budget) VALUES ('Migration Project', 'MP-001', 50000.00);
INSERT INTO tasks (title, project_id, status) VALUES ('Initial Data Setup', 1, 'in_progress');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
COMMENT ON TABLE projects IS 'Stores main corporate project entities';
COMMENT ON COLUMN projects.budget IS 'Financial allocation for the project';
COMMENT ON TABLE tasks IS 'Individual work items assigned to users';
COMMENT ON COLUMN tasks.complexity_score IS 'Estimated difficulty from 1 to 10';