DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    department_id INTEGER,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_metadata TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    established_date DATE,
    description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    project_priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    details TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE,
    role_in_project VARCHAR(100),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    notes TEXT,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON users TO team_lead;
GRANT SELECT ON projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;
GRANT SELECT ON project_members TO team_lead;

INSERT INTO departments (name, location, budget, head_of_department, established_date, description) VALUES ('Engineering', 'Building A', 500000.00, 'Jane Doe', '2020-01-01', 'Core development team');
INSERT INTO departments (name, location, budget, head_of_department, established_date, description) VALUES ('Design', 'Building B', 200000.00, 'John Smith', '2020-02-01', 'Creative and UI team');

INSERT INTO users (username, email, role_name, department_id) VALUES ('alice_eng', 'alice@company.com', 'Developer', 1);
INSERT INTO users (username, email, role_name, department_id) VALUES ('bob_design', 'bob@company.com', 'Designer', 2);

INSERT INTO projects (title, manager_id, department_id, start_date, end_date, project_priority, budget_allocated) VALUES ('Database Migration', 1, 1, '2023-10-01', '2024-01-01', 1, 50000.00);
INSERT INTO projects (title, manager_id, department_id, start_date, end_date, project_priority, budget_allocated) VALUES ('UI Redesign', 2, 2, '2023-11-01', '2024-02-01', 2, 30000.00);

INSERT INTO project_members (project_id, user_id, assignment_date, role_in_project, hours_allocated, is_lead) VALUES (1, 1, '2023-10-01', 'Lead Developer', 40, TRUE);
INSERT INTO project_members (project_id, user_id, assignment_date, role_in_project, hours_allocated, is_lead) VALUES (2, 2, '2023-11-01', 'Lead Designer', 35, TRUE);

INSERT INTO project_tasks (project_id, task_name, assigned_user_id, due_date, status, priority_level, created_by) VALUES (1, 'Schema Design', 1, '2023-10-15', 'In Progress', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, due_date, status, priority_level, created_by) VALUES (1, 'Data Migration Script', 1, '2023-10-30', 'Pending', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, due_date, status, priority_level, created_by) VALUES (2, 'Wireframes', 2, '2023-11-15', 'Completed', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, due_date, status, priority_level, created_by) VALUES (2, 'Visual Assets', 2, '2023-12-01', 'Pending', 2, 2);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;

INSERT INTO users (username, email, role_name, department_id) VALUES ('admin_user', 'admin@company.com', 'Admin', 1);
INSERT INTO users (username, email, role_name, department_id) VALUES ('guest_user', 'guest@company.com', 'Guest', 2);
INSERT INTO users (username, email, role_name, department_id) VALUES ('hr_user', 'hr@company.com', 'HR', 1);
INSERT INTO users (username, email, role_name, department_id) VALUES ('finance_user', 'finance@company.com', 'Finance', 1);
INSERT INTO users (username, email, role_name, department_id) VALUES ('support_user', 'support@company.com', 'Support', 2);

INSERT INTO project_tasks (project_id, task_name, assigned_user_id, due_date, status, priority_level, created_by) VALUES (1, 'Documentation', 3, '2023-12-31', 'Pending', 3, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, due_date, status, priority_level, created_by) VALUES (2, 'Feedback Loop', 4, '2023-12-15', 'Pending', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, due_date, status, priority_level, created_by) VALUES (1, 'Testing', 5, '2024-01-05', 'Pending', 1, 1);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_eng';
UPDATE projects SET details = 'Full database refactoring' WHERE project_id = 1;
UPDATE projects SET details = 'Modernizing the look and feel' WHERE project_id = 2;