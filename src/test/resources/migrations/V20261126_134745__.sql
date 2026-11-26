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
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours FLOAT,
    actual_hours FLOAT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Building B');

INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (3, 'David', 'Davis', 'david@company.com', 80000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (3, 'Eve', 'White', 'eve@company.com', 82000, 'active');

INSERT INTO projects (name, manager_id, priority, description) VALUES ('Database Migration', 1, 1, 'Migrate legacy data');
INSERT INTO projects (name, manager_id, priority, description) VALUES ('Mobile App', 2, 2, 'Build iOS version');
INSERT INTO projects (name, manager_id, priority, description) VALUES ('Web Portal', 1, 3, 'Internal Dashboard');

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 20.0);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data Import', 2, 40.0);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'UI Mockups', 2, 15.0);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;