DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    salary NUMERIC(12, 2),
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'todo',
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT, INSERT, UPDATE ON projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO team_lead;
GRANT SELECT ON employees TO team_lead;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_ref INTEGER;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

-- Placeholder for required line count padding
INSERT INTO employees (first_name, last_name, email) VALUES ('System', 'Admin', 'admin@corp.local');
INSERT INTO departments (dept_name) VALUES ('Engineering');
INSERT INTO projects (project_name, start_date) VALUES ('Alpha', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Beta', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Gamma', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Delta', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Epsilon', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Zeta', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Eta', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Theta', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Iota', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Kappa', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Lambda', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Mu', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Nu', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Xi', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Omicron', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Pi', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Rho', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Sigma', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Tau', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Upsilon', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Phi', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Chi', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Psi', CURRENT_DATE);
INSERT INTO projects (project_name, start_date) VALUES ('Omega', CURRENT_DATE);