DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employee_profiles(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_description VARCHAR(100),
    allocated_percentage INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT, UPDATE ON tasks, task_comments, project_assignments TO developer_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 'Tech Lead');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 'Developer');
INSERT INTO projects (project_name, start_date, deadline, priority_level, status, manager_id) VALUES ('Migration Alpha', '2023-01-01', '2024-12-31', 1, 'in-progress', 1);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours, actual_hours, completion_percentage) VALUES (1, 'Schema Design', 'Define database schema', 2, 40, 35, 100);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours, actual_hours, completion_percentage) VALUES (1, 'User Auth', 'Implement security', 2, 80, 20, 25);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Great job on the schema definition.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Working on the authentication logic now.');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (1, 1, 'Project Manager', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (1, 2, 'Senior Developer', 100);

ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_snapshot INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE employee_profiles ADD COLUMN internal_phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_reference TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE tasks SET severity_score = 5 WHERE completion_percentage < 50;
UPDATE projects SET progress_snapshot = 10 WHERE status = 'in-progress';
UPDATE employee_profiles SET access_level = 2 WHERE job_title = 'Tech Lead';
UPDATE departments SET department_head_id = 1 WHERE department_name = 'Engineering';

COMMIT;