DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_city VARCHAR(100)
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    phone_number VARCHAR(20),
    address_line_1 TEXT,
    address_line_2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status VARCHAR(50),
    created_by INT REFERENCES users_profiles(id),
    assigned_department_id INT REFERENCES departments(id),
    is_public BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    tags TEXT[]
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INT REFERENCES users_profiles(id),
    completed BOOLEAN DEFAULT FALSE,
    severity_rank INT,
    estimated_cost FLOAT,
    dependency_task_id INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    user_id INT REFERENCES users_profiles(id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path TEXT
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, code, manager_name, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, manager_name, budget) VALUES ('Marketing', 'MKT', 'Bob Jones', 250000.00);

INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('jsmith', 'jsmith@example.com', 'John', 'Smith', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('droe', 'droe@example.com', 'Jane', 'Doe', 2);

INSERT INTO projects (title, description, status, created_by) VALUES ('Database Migration', 'Migrate production data', 'IN_PROGRESS', 1);
INSERT INTO projects (title, description, status, created_by) VALUES ('Brand Refresh', 'New logo assets', 'PLANNED', 2);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Backup', 'Full database backup', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Schema Dev', 'Write migration scripts', 1);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial backup successful');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Working on the index updates');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Creative Lead');

ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN last_synced_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE project_assignments ADD COLUMN permissions_mask INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN encryption_level INT DEFAULT 0;

INSERT INTO departments (name, code, manager_name, budget) VALUES ('HR', 'HR', 'Eve White', 100000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('ewhite', 'ewhite@example.com', 'Eve', 'White', 3);
INSERT INTO projects (title, description, status, created_by) VALUES ('Payroll System', 'Automate payroll', 'PLANNED', 3);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (3, 'Compliance Check', 'Legal review', 3);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Awaiting approval');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'HR Manager');

UPDATE users_profiles SET is_admin = TRUE WHERE username = 'jsmith';
UPDATE projects SET status = 'COMPLETED' WHERE id = 1;
UPDATE project_tasks SET completed = TRUE WHERE id = 1;
UPDATE departments SET budget = budget + 10000.00 WHERE code = 'ENG';
UPDATE users_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'droe';
UPDATE projects SET version_number = 2 WHERE id = 2;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE id = 2;
UPDATE departments SET location_city = 'New York' WHERE code = 'HR';
UPDATE task_comments SET last_modified = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET last_synced_at = CURRENT_TIMESTAMP WHERE id = 3;