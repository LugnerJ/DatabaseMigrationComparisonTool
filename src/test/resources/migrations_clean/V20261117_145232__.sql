DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_read;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    date_of_birth DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_read;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Human Resources', 'HR'), ('Finance', 'FIN'), ('Marketing', 'MKT'), ('Research', 'R&D');

INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@org.com', 1), ('hr_rep', 'hr@org.com', 2), ('fin_manager', 'fin@org.com', 3);

INSERT INTO projects (title, description, budget) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', 50000.00), ('Internal Audit', 'Annual review', 10000.00);

INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup VPC', 1, 'In Progress'), (1, 'Load Data', 2, 'Pending'), (2, 'Review Ledgers', 1, 'Completed');

INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (1, 'System Administrator', '555-0101'), (2, 'HR Specialist', '555-0102'), (3, 'Finance Lead', '555-0103');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead'), (1, 2, 'Coordinator'), (2, 3, 'Auditor');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started infrastructure setup.'), (3, 3, 'Ledgers balanced correctly.');

ALTER TABLE users ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;

UPDATE tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE projects SET priority_level = 'high' WHERE id = 1;
UPDATE departments SET budget_center_code = 'BCC-001' WHERE code = 'ENG';
UPDATE user_profiles SET emergency_contact_name = 'Jane Doe' WHERE user_id = 1;

INSERT INTO departments (name, code, budget_center_code) VALUES ('Support', 'SPT', 'BCC-006'), ('Sales', 'SAL', 'BCC-007'), ('Security', 'SEC', 'BCC-008'), ('Operations', 'OPS', 'BCC-009'), ('Legal', 'LGL', 'BCC-010');

INSERT INTO users (username, email, department_id) VALUES ('support_t1', 's1@org.com', 6), ('sales_rep1', 's2@org.com', 7), ('security_off', 's3@org.com', 8), ('ops_lead', 's4@org.com', 9), ('legal_counsel', 's5@org.com', 10);

INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (1, 'Write Documentation', 3, 'Backlog', 20), (2, 'Compliance Check', 2, 'Pending', 15), (2, 'Sign-off', 1, 'Pending', 5), (1, 'Testing', 2, 'Pending', 30), (1, 'Deploy', 1, 'Backlog', 10);

INSERT INTO project_assignments (project_id, user_id, role, access_level) VALUES (1, 4, 'Support', 2), (2, 5, 'Legal Review', 3);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Review the migration plan carefully'), (4, 4, 'Will start testing once VPC is ready'), (5, 5, 'Waiting for legal approval on project terms');

DELETE FROM task_comments WHERE comment_text = 'Delete-me-sample';

COMMIT;