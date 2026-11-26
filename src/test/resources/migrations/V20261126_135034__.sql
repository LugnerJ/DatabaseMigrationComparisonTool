DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_alice;
DROP ROLE IF EXISTS user_bob;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    status VARCHAR(20),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, dept_id, bio) VALUES ('alice_mgr', 'alice@company.com', 1, 'Senior Project Manager');
INSERT INTO users (username, email, dept_id, bio) VALUES ('bob_dev', 'bob@company.com', 1, 'Full Stack Developer');
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Core Migration', 'Database migration project', '2023-10-01', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Initial Schema Design', 'COMPLETED', 40);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Data Validation', 'IN_PROGRESS', 80);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Schema design approved by stakeholders');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (task_id, user_id, notes) VALUES (2, 2, 'Focus on integrity constraints');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score REAL;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_index FLOAT;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN internal_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER DEFAULT 0;