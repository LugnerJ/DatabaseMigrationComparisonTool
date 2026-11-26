DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    account_status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    is_active BOOLEAN
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_manager;

GRANT SELECT ON TABLE departments TO read_only_analyst;
GRANT SELECT ON TABLE users TO read_only_analyst;
GRANT SELECT ON TABLE projects TO read_only_analyst;
GRANT SELECT ON TABLE project_tasks TO read_only_analyst;
GRANT SELECT ON TABLE task_comments TO read_only_analyst;
GRANT SELECT ON TABLE project_assignments TO read_only_analyst;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN max_weekly_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN onboarding_date DATE;
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;

INSERT INTO departments (department_id, department_name, office_location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO users (user_id, username, email_address) VALUES (1, 'admin', 'admin@company.com');
INSERT INTO projects (project_id, project_title, manager_id) VALUES (1, 'Migration Project', 1);
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1, 1, 'Initial Setup');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 1, 'Started migration');
INSERT INTO project_assignments (assignment_id, project_id, user_id) VALUES (1, 1, 1);