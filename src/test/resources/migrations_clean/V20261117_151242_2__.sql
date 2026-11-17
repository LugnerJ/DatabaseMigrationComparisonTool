DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) NOT NULL,
    full_name VARCHAR(255),
    phone_number VARCHAR(20),
    hired_date DATE,
    salary_grade INTEGER,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    complexity_level VARCHAR(20)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES user_profiles(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, internal_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (name, internal_code) VALUES ('Marketing', 'MKT-01');
INSERT INTO departments (name, internal_code) VALUES ('Human Resources', 'HR-01');
INSERT INTO departments (name, internal_code) VALUES ('Finance', 'FIN-01');
INSERT INTO departments (name, internal_code) VALUES ('Sales', 'SLS-01');

INSERT INTO user_profiles (username, email, role, full_name) VALUES ('admin', 'admin@corp.com', 'ADMIN', 'System Admin');
INSERT INTO user_profiles (username, email, role, full_name) VALUES ('dev1', 'dev1@corp.com', 'DEVELOPER', 'John Doe');
INSERT INTO user_profiles (username, email, role, full_name) VALUES ('dev2', 'dev2@corp.com', 'DEVELOPER', 'Jane Smith');
INSERT INTO user_profiles (username, email, role, full_name) VALUES ('manager1', 'manager1@corp.com', 'MANAGER', 'Bob Wilson');

INSERT INTO projects (name, budget, status, priority) VALUES ('Alpha Project', 50000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (name, budget, status, priority) VALUES ('Beta Project', 75000.00, 'PLANNING', 2);
INSERT INTO projects (name, budget, status, priority) VALUES ('Gamma Project', 120000.00, 'COMPLETED', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Database Design', 2, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'API Development', 3, 80);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Frontend Wireframes', 2, 20);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Initial schema definition complete.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 4, 'Looks good, proceed to implementation.');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;

COMMENT ON TABLE projects IS 'Main repository for company initiatives';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget in USD';
COMMENT ON TABLE user_profiles IS 'Employee information and system roles';
COMMENT ON COLUMN user_profiles.salary_grade IS 'Internal classification for payroll';

CREATE VIEW active_employee_projects AS SELECT u.full_name, p.name FROM user_profiles u JOIN project_assignments pa ON u.id = pa.user_id JOIN projects p ON pa.project_id = p.id WHERE u.active_status = TRUE;

VACUUM ANALYZE;