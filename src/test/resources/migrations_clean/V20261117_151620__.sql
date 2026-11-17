DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(10),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES users(user_id),
    client_contact VARCHAR(255),
    is_internal BOOLEAN DEFAULT FALSE,
    project_description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    task_status VARCHAR(50),
    complexity_score INTEGER,
    progress_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN location VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE users ADD COLUMN language_code VARCHAR(5);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;

INSERT INTO users (username, email, status, account_type) VALUES ('admin_user', 'admin@corp.com', 'active', 'admin');
INSERT INTO users (username, email, status, account_type) VALUES ('dev_user', 'dev@corp.com', 'active', 'standard');
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha migration', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Beta analytics', 75000.00, '2023-02-01', 2);
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Database Schema Design', 'in-progress');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Data Cleaning', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'API Implementation', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Report Generation', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Unit Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Visualization', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Deployment', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Security Audit', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Documentation', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Client Review', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 1', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 2', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 3', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 4', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 5', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 6', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 7', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 8', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 9', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 10', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 11', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 12', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 13', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 14', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 15', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 16', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 17', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 18', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 19', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 20', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 21', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 22', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 23', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 24', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 25', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 26', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 27', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 28', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 29', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 30', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 31', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 32', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 33', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 34', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 35', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 36', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 37', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 38', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 39', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 40', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 41', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 42', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 43', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 44', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 45', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 46', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 47', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 48', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (1, 'Extra Task 49', 'pending');
INSERT INTO project_tasks (project_id, task_name, task_status) VALUES (2, 'Extra Task 50', 'pending');