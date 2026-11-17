DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS service_user_app;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    notes TEXT
);
CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    security_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users_app(id),
    total_budget NUMERIC(15, 2),
    tags TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50),
    permissions_mask INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_app(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    priority INTEGER,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS confidential_data TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000.00, 'Berlin');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 200000.00, 'Munich');
INSERT INTO users_app (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'john.doe@example.com', 'John', 'Doe', 1);
INSERT INTO users_app (username, email, first_name, last_name, department_id) VALUES ('asmith', 'alice.smith@example.com', 'Alice', 'Smith', 2);
INSERT INTO projects (project_name, start_date, owner_id, total_budget) VALUES ('Core System Update', '2023-01-01', 1, 150000.00);
INSERT INTO projects (project_name, start_date, owner_id, total_budget) VALUES ('Annual Campaign', '2023-02-15', 2, 75000.00);
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Architect');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 2, 'Lead');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Refactor Database', 1, 40.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Design Banners', 2, 20.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Write Documentation', 1, 10.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Social Media Post', 2, 5.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Security Review', 1, 15.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Email Blast', 2, 8.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Unit Testing', 1, 30.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Content Review', 2, 12.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Deployment', 1, 5.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Final Report', 2, 4.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Integration Test', 1, 20.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Feedback Analysis', 2, 6.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'CI Pipeline', 1, 10.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Budget Review', 2, 3.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Monitoring Setup', 1, 8.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Client Meeting', 2, 2.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Log Configuration', 1, 4.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Vendor Negotiation', 2, 7.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Access Control', 1, 12.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Campaign Launch', 2, 1.0);