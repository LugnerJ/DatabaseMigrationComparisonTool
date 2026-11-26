DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    performance_rating INT,
    years_of_experience INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    client_name VARCHAR(200)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_in_project VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    hours_allocated NUMERIC(10, 2),
    completion_percentage INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT, UPDATE ON project_assignments TO staff_user;

INSERT INTO users (username, email, department, performance_rating, years_of_experience) VALUES ('pm_admin', 'admin@corp.com', 'Management', 5, 10);
INSERT INTO users (username, email, department, performance_rating, years_of_experience) VALUES ('dev_one', 'dev1@corp.com', 'Engineering', 4, 3);
INSERT INTO users (username, email, department, performance_rating, years_of_experience) VALUES ('dev_two', 'dev2@corp.com', 'Engineering', 5, 5);

INSERT INTO projects (project_name, start_date, budget, status, client_name) VALUES ('Apollo', '2023-01-01', 500000.00, 'In Progress', 'SpaceCorp');
INSERT INTO projects (project_name, start_date, budget, status, client_name) VALUES ('Zeus', '2023-06-01', 750000.00, 'Planning', 'CloudService');

INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (1, 'Setup DB', 'Initialize PostgreSQL instances', 1, 'Completed');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (1, 'Auth Module', 'Implement OAuth2 flows', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (2, 'Design API', 'Define REST endpoints', 1, 'Pending');

INSERT INTO project_members (project_id, user_id, role_in_project, assigned_date) VALUES (1, 1, 'Manager', '2023-01-01');
INSERT INTO project_members (project_id, user_id, role_in_project, assigned_date) VALUES (1, 2, 'Lead Developer', '2023-01-05');
INSERT INTO project_members (project_id, user_id, role_in_project, assigned_date) VALUES (2, 3, 'Backend Developer', '2023-06-05');

INSERT INTO project_assignments (task_id, user_id, hours_allocated, completion_percentage) VALUES (1, 2, 40.00, 100);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, completion_percentage) VALUES (2, 2, 80.00, 20);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, completion_percentage) VALUES (3, 3, 60.00, 0);

INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (1, 2, 'Database setup complete.', '2023-01-10 10:00:00');
INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (2, 1, 'Review the auth flow specs.', '2023-01-11 09:00:00');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_members ADD COLUMN availability_percentage INT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN severity_score INT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0.00;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_id INT;
ALTER TABLE project_members ADD COLUMN team_lead_id INT;
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN deadline_extension_days INT;
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(20) DEFAULT 'Unverified';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;