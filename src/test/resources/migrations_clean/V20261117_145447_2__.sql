DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    joined_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES user_profiles(id),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    total_budget NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(100),
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE user_profiles TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_members TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN alternative_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
INSERT INTO departments (name, code, budget, description) VALUES ('Engineering', 'ENG', 500000.00, 'Main software development');
INSERT INTO departments (name, code, budget, description) VALUES ('HR', 'HR', 100000.00, 'Human Resources department');
INSERT INTO departments (name, code, budget, description) VALUES ('Marketing', 'MKT', 250000.00, 'Marketing and sales');
INSERT INTO departments (name, code, budget, description) VALUES ('Legal', 'LEG', 150000.00, 'Legal affairs');
INSERT INTO departments (name, code, budget, description) VALUES ('Finance', 'FIN', 300000.00, 'Financial accounting');
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'john@example.com', 'John', 'Doe', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'alice@example.com', 'Alice', 'Smith', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('bwayne', 'bruce@example.com', 'Bruce', 'Wayne', 2);
INSERT INTO projects (title, owner_id, status, total_budget) VALUES ('Alpha Migration', 1, 'In Progress', 50000.00);
INSERT INTO projects (title, owner_id, status, total_budget) VALUES ('Beta Release', 2, 'Planning', 75000.00);
INSERT INTO project_tasks (project_id, title, assigned_to, category) VALUES (1, 'Setup DB', 1, 'Infrastructure');
INSERT INTO project_tasks (project_id, title, assigned_to, category) VALUES (1, 'Schema Migration', 2, 'Database');
INSERT INTO project_tasks (project_id, title, assigned_to, category) VALUES (2, 'UI Mockups', 1, 'Design');
INSERT INTO project_tasks (project_id, title, assigned_to, category) VALUES (2, 'API Design', 2, 'Backend');