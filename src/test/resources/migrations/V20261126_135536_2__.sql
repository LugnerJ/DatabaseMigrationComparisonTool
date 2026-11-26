DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    category_id INTEGER REFERENCES categories(category_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    priority VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE users TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO categories (name, priority_level) VALUES ('Development', 1), ('Design', 2), ('Research', 3), ('Operations', 4), ('Support', 5);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com'), ('dev_lead', 'lead@example.com'), ('analyst_pro', 'analyst@example.com');

INSERT INTO projects (title, description, owner_id, category_id, budget) 
VALUES ('System Overhaul', 'Updating core architecture', 1, 1, 50000.00),
       ('UI Refactoring', 'Modernizing user interface', 2, 2, 25000.00),
       ('Market Study', 'Deep dive into competitor pricing', 1, 3, 10000.00);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority) 
VALUES (1, 'Database Migration', 2, '2024-12-01 10:00:00', 40, 'High'),
       (1, 'API Documentation', 2, '2024-12-15 17:00:00', 20, 'Medium'),
       (2, 'Color Palette Update', 1, '2024-11-20 09:00:00', 10, 'Low'),
       (3, 'Data Extraction', 3, '2024-11-25 12:00:00', 30, 'High'),
       (3, 'Report Generation', 3, '2024-12-05 12:00:00', 15, 'Medium');

INSERT INTO project_members (project_id, user_id, role) 
VALUES (1, 1, 'Owner'), (1, 2, 'Lead Developer'), (2, 2, 'Designer'), (3, 3, 'Analyst');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;

-- Finalizing infrastructure
COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON TABLE projects IS 'Stores project metadata and budgeting info';
COMMENT ON TABLE project_tasks IS 'Granular breakdown of project requirements';
COMMENT ON COLUMN users.email IS 'Primary contact email';
COMMENT ON COLUMN projects.budget IS 'Approved project budget';
COMMENT ON COLUMN project_tasks.due_date IS 'Deadline for task';