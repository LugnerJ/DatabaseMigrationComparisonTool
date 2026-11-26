DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    department_code VARCHAR(50),
    employee_grade INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    project_status VARCHAR(50),
    internal_code VARCHAR(50) UNIQUE,
    notes TEXT,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT,
    severity VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;
GRANT SELECT ON TABLE users TO report_user;
GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE project_tasks TO report_user;
GRANT SELECT ON TABLE task_comments TO report_user;
GRANT SELECT ON TABLE project_assignments TO report_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN storage_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN employee_grade SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN is_internal SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN severity SET DEFAULT 'NORMAL';
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 100;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('ALPHA', '2023-01-01', 'PROJ-001');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('BETA', '2023-02-01', 'PROJ-002');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('GAMMA', '2023-03-01', 'PROJ-003');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('DELTA', '2023-04-01', 'PROJ-004');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('EPSILON', '2023-05-01', 'PROJ-005');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('ZETA', '2023-06-01', 'PROJ-006');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('ETA', '2023-07-01', 'PROJ-007');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('THETA', '2023-08-01', 'PROJ-008');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('IOTA', '2023-09-01', 'PROJ-009');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('KAPPA', '2023-10-01', 'PROJ-010');
COMMIT;