DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INT,
    priority_level INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(id),
    status VARCHAR(50),
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE projects ADD COLUMN department_owner_id INT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255)[];
ALTER TABLE tasks ADD COLUMN archived_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN view_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hours_logged INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workspace_id INT;

INSERT INTO departments (name, location, budget, manager_name, internal_code) VALUES ('Engineering', 'Building A', 500000, 'Alice Smith', 'ENG-001');
INSERT INTO departments (name, location, budget, manager_name, internal_code) VALUES ('Sales', 'Building B', 300000, 'Bob Jones', 'SAL-001');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Roe', 'jane.roe@corp.com', 'Manager');
INSERT INTO projects (name, status, priority_level) VALUES ('Migration Alpha', 'In Progress', 1);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup DB', 'Open', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initialization complete');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Backend Dev');