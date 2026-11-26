DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS project_manager;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS pm_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE,
    employee_grade INTEGER
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description VARCHAR(500),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);

CREATE ROLE analyst_role;
CREATE ROLE project_manager;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER pm_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, users, projects TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks, project_members TO project_manager;
GRANT analyst_role TO reporting_user;
GRANT project_manager TO pm_user;

INSERT INTO departments (department_name, budget_limit) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget_limit) VALUES ('HR', 100000.00);

INSERT INTO users (username, email, department_id, hired_date, employee_grade) 
VALUES ('admin_user', 'admin@corp.com', 1, '2023-01-01', 10);
INSERT INTO users (username, email, department_id, hired_date, employee_grade) 
VALUES ('pm_lead', 'pm@corp.com', 1, '2023-02-15', 8);

INSERT INTO projects (project_name, owner_id, start_date, status_code) 
VALUES ('Database Migration', 1, '2024-01-01', 'IN_PROGRESS');

INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score)
VALUES (1, 'Setup schemas', 10, 5);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score)
VALUES (1, 'Configure users', 5, 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score)
VALUES (1, 'Validate constraints', 8, 4);

INSERT INTO user_profiles (user_id, bio, skills) 
VALUES (1, 'Database Architect', ARRAY['PostgreSQL', 'SQL', 'Python']);
INSERT INTO user_profiles (user_id, bio, skills) 
VALUES (2, 'Project Manager', ARRAY['Agile', 'Jira', 'Scrum']);

ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'MEDIUM';

INSERT INTO departments (department_name, budget_limit) VALUES ('Finance', 300000.00);
INSERT INTO departments (department_name, budget_limit) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget_limit) VALUES ('Sales', 400000.00);
INSERT INTO departments (department_name, budget_limit) VALUES ('Operations', 600000.00);

INSERT INTO users (username, email, department_id, hired_date, employee_grade) 
VALUES ('finance_analyst', 'fin@corp.com', 3, '2023-03-01', 5);
INSERT INTO users (username, email, department_id, hired_date, employee_grade) 
VALUES ('marketing_specialist', 'mkt@corp.com', 4, '2023-04-10', 4);
INSERT INTO users (username, email, department_id, hired_date, employee_grade) 
VALUES ('sales_rep', 'sales@corp.com', 5, '2023-05-20', 3);
INSERT INTO users (username, email, department_id, hired_date, employee_grade) 
VALUES ('ops_manager', 'ops@corp.com', 6, '2023-06-15', 7);

INSERT INTO projects (project_name, owner_id, start_date, status_code, progress_percentage) 
VALUES ('Quarterly Review', 2, '2024-02-01', 'PLANNED', 0);
INSERT INTO projects (project_name, owner_id, start_date, status_code, progress_percentage) 
VALUES ('Marketing Campaign', 2, '2024-03-01', 'PLANNED', 0);
INSERT INTO projects (project_name, owner_id, start_date, status_code, progress_percentage) 
VALUES ('Sales Growth', 2, '2024-04-01', 'PLANNED', 0);

INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score, priority_label)
VALUES (2, 'Gather reports', 12, 3, 'HIGH');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score, priority_label)
VALUES (2, 'Review budget', 6, 4, 'MEDIUM');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score, priority_label)
VALUES (3, 'Design graphics', 20, 7, 'HIGH');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score, priority_label)
VALUES (3, 'Run ads', 15, 5, 'MEDIUM');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score, priority_label)
VALUES (4, 'Lead generation', 25, 8, 'HIGH');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score, priority_label)
VALUES (4, 'Client meetings', 10, 6, 'LOW');

UPDATE users SET is_verified = TRUE WHERE id IN (1, 2);
UPDATE projects SET progress_percentage = 25 WHERE id = 1;

ALTER TABLE users ALTER COLUMN employee_grade SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'PENDING';
ALTER TABLE project_tasks ALTER COLUMN priority_label SET DEFAULT 'LOW';

INSERT INTO user_profiles (user_id, bio, skills) 
VALUES (3, 'Finance Specialist', ARRAY['Excel', 'Oracle', 'Budgeting']);
INSERT INTO user_profiles (user_id, bio, skills) 
VALUES (4, 'Creative Lead', ARRAY['Adobe', 'Social Media', 'Content']);
INSERT INTO user_profiles (user_id, bio, skills) 
VALUES (5, 'Sales Expert', ARRAY['Negotiation', 'CRM', 'Cold Calling']);
INSERT INTO user_profiles (user_id, bio, skills) 
VALUES (6, 'Operations Lead', ARRAY['Logistics', 'Supply Chain', 'Planning']);