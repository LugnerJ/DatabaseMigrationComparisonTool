DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'open',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO worker_user;
GRANT SELECT, INSERT ON task_comments TO worker_user;
GRANT SELECT ON project_assignments TO worker_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, is_manager) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, salary, is_manager) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 80000, FALSE);
INSERT INTO employees (department_id, first_name, last_name, email, salary, is_manager) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, FALSE);
INSERT INTO employees (department_id, first_name, last_name, email, salary, is_manager) VALUES (3, 'David', 'Davis', 'david@company.com', 70000, FALSE);

INSERT INTO projects (department_id, name, description, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', 1);
INSERT INTO projects (department_id, name, description, priority) VALUES (1, 'API Refactoring', 'Clean up legacy code', 2);
INSERT INTO projects (department_id, name, description, priority) VALUES (2, 'Brand Refresh', 'Update visual identity', 1);

INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Setup VPC', 'in_progress', 1);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Migrate DB', 'open', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (2, 'Write documentation', 'open', 2);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Starting the network configuration.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Let me know when the subnets are ready.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'The database schema needs verification.');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Cloud Engineer', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Developer', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN lead_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN audit_trail VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN experience_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20)