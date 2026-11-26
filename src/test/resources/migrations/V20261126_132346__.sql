DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location_id INTEGER,
    head_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    rank_level INTEGER DEFAULT 1,
    emergency_contact VARCHAR(255),
    notes TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50),
    phase VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    created_by INTEGER,
    last_modified_by INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20)
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    team_name VARCHAR(100),
    employee_id INTEGER REFERENCES employees(id),
    role_title VARCHAR(100),
    joining_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_start DATE,
    assignment_end DATE,
    role VARCHAR(100),
    allocation_percentage INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN audit_trail VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_completion_rate FLOAT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN billable_hours_limit INTEGER;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'White', 'bob@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Green', 'charlie@corp.com', 3);
INSERT INTO projects (name, description, status, priority) VALUES ('Alpha', 'Core Platform Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (name, description, status, priority) VALUES ('Beta', 'Market Expansion', 'PLANNED', 2);
INSERT INTO projects (name, description, status, priority) VALUES ('Gamma', 'Employee Portal', 'COMPLETED', 3);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Setup CI/CD', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Refactor DB', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Ad Campaign', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on the pipeline');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Pending review');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Migration script ready');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Drafting copy');
INSERT INTO team_members (team_name, employee_id, role_title) VALUES ('Backend', 1, 'Lead Developer');
INSERT INTO team_members (team_name, employee_id, role_title) VALUES ('Frontend', 2, 'Senior Engineer');
INSERT INTO team_members (team_name, employee_id, role_title) VALUES ('Marketing', 3, 'Strategist');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');