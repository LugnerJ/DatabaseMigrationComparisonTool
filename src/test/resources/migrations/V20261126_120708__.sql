DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INT,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level SMALLINT DEFAULT 1
);

CREATE TABLE employee_profiles (
    employee_id INT PRIMARY KEY REFERENCES employees(id),
    biography TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    years_experience INT DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    deadline DATE,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 3,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000.00, 102);

INSERT INTO employees (username, email, hire_date, salary, department_id) VALUES ('alice_dev', 'alice@company.com', '2022-01-15', 85000, 1);
INSERT INTO employees (username, email, hire_date, salary, department_id) VALUES ('bob_mgr', 'bob@company.com', '2021-06-01', 95000, 1);

INSERT INTO projects (project_code, title, start_date, manager_id) VALUES ('PRJ-001', 'Database Migration Alpha', '2023-10-01', 2);
INSERT INTO projects (project_code, title, start_date, manager_id) VALUES ('PRJ-002', 'Cloud Infrastructure Setup', '2023-11-01', 2);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Import', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Load Balancer Config', 1, 15);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Project Manager');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 2, 'Senior Engineer');

INSERT INTO employee_profiles (employee_id, biography, years_experience) VALUES (1, 'Expert in backend systems.', 5);
INSERT INTO employee_profiles (employee_id, biography, years_experience) VALUES (2, 'Strategic leader with 10 years in IT.', 10);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial schema looks good.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Approved. Proceed to implementation.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Waiting for source data.');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN progress_percent INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN blocked_by INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT DEFAULT 40;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT DEFAULT 1;