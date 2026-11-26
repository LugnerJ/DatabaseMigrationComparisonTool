DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    description TEXT,
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000);

INSERT INTO projects (project_name, deadline, description, owner_id) VALUES ('Cloud Migration', '2025-12-31', 'Move infra to cloud', 1);

INSERT INTO tasks (project_id, title, status, estimated_hours, assigned_to) VALUES (1, 'Setup VPC', 'in-progress', 20, 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'VPC initialized successfully', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN urgency_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocked_by_issue BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;