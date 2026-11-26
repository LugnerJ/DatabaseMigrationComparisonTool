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
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    performance_score INTEGER,
    emergency_contact VARCHAR(255),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    metadata_info TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER,
    tags VARCHAR(255)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    access_level VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER REFERENCES tasks(id);
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER REFERENCES employees(id);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building C', 100000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 80000.00, 'Software Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 65000.00, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (3, 'David', 'Davis', 'david@company.com', 75000.00, 'Accountant');

INSERT INTO projects (owner_id, name, description, status, project_code) VALUES (1, 'Migration V1', 'Database migration project', 'In Progress', 'MIG-001');
INSERT INTO projects (owner_id, name, description, status, project_code) VALUES (1, 'Cloud Sync', 'Syncing data to cloud', 'Planned', 'SYNC-002');
INSERT INTO projects (owner_id, name, description, status, project_code) VALUES (2, 'Refactor', 'Code cleanup', 'Completed', 'REF-003');

INSERT INTO tasks (project_id, assignee_id, title, description, estimated_hours) VALUES (1, 2, 'Setup DB', 'Initialize base schemas', 10);
INSERT INTO tasks (project_id, assignee_id, title, description, estimated_hours) VALUES (1, 2, 'Define Constraints', 'Add integrity checks', 5);
INSERT INTO tasks (project_id, assignee_id, title, description, estimated_hours) VALUES (2, 1, 'API Connection', 'Connect to REST API', 20);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup looks good.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Need more time for testing.');

INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (2, 1, 'Project Manager');