DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_member FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    milestone_name VARCHAR(150) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_project_milestone FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned_user FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_user_comment FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_assignment_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignment_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (title, description, budget, status) VALUES ('Initial Infrastructure Migration', 'Setting up core database tables', 50000.00, 'in_progress');
INSERT INTO projects (title, description, budget, status) VALUES ('UI Development', 'Design and implementation of frontend', 75000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('API Optimization', 'Refactoring endpoints for better latency', 25000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('Security Audit', 'Reviewing access controls', 10000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('Database Schema Update', 'Updating constraints and triggers', 5000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('Cloud Deployment', 'Setting up CI/CD pipeline', 15000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('User Feedback Integration', 'Processing user survey data', 3000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('Marketing Campaign', 'Social media integration', 20000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('Legacy Data Import', 'Converting CSV data to SQL format', 8000.00, 'planned');
INSERT INTO projects (title, description, budget, status) VALUES ('Performance Monitoring', 'Setting up metrics dashboard', 12000.00, 'planned');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Completion', '2024-12-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 2 Completion', '2025-01-01');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Define Schema', 'Create primary table structure');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Index Creation', 'Add indices for performance');
INSERT INTO project_tasks (project_id, title, description) VALUES (2, 'Login Page', 'Develop landing interface');
INSERT INTO project_tasks (project_id, title, description) VALUES (2, 'Dashboard', 'Data visualization charts');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema design looks good.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Ensure indices cover join columns.');
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 4);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Root access administrator');