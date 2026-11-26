DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    role VARCHAR(50),
    phone_number VARCHAR(20),
    years_of_experience INTEGER DEFAULT 0,
    performance_rating INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    total_budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    progress_percentage INTEGER DEFAULT 0
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    complexity_score INTEGER,
    dependency_task_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    hours_allocated INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
INSERT INTO departments (name, location, budget, office_floor) VALUES ('Engineering', 'Building A', 500000.00, 1);
INSERT INTO departments (name, location, budget, office_floor) VALUES ('Human Resources', 'Building B', 150000.00, 2);
INSERT INTO departments (name, location, budget, office_floor) VALUES ('Marketing', 'Building C', 250000.00, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id, role) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 1, 'Developer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, role) VALUES ('Bob', 'Johnson', 'bob@company.com', 95000.00, 1, 'Manager');
INSERT INTO projects (project_name, description, status, priority, total_budget, manager_id, project_code) VALUES ('Alpha', 'Migration project', 'In Progress', 'High', 100000.00, 2, 'PRJ-001');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Setup Database', 1, '2024-12-31', 40, 'High');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Ensure indexes are created');
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hours_allocated) VALUES (1, 1, 'Lead Dev', 160);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO employees (first_name, last_name, email, salary, department_id, role, middle_name) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000.00, 2, 'HR Specialist', 'Ray');
INSERT INTO projects (project_name, description, status, priority, total_budget, manager_id, project_code, version_number) VALUES ('Beta', 'Research project', 'Planning', 'Medium', 50000.00, 2, 'PRJ-002', 1);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level, severity_level) VALUES (2, 'Market Research', 1, '2025-01-15', 20, 'Medium', 'Low');
INSERT INTO task_comments (task_id, author_id, comment_text, reaction_count) VALUES (2, 1, 'Initial phase completed', 5);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hours_allocated, skill_level) VALUES (2, 2, 'Advisor', 10, 'Senior');