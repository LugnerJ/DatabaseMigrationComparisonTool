DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_count INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50)
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(id);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_assignments_task ON project_assignments(task_id);

INSERT INTO departments (name, budget, head_count, location, region) VALUES ('Engineering', 5000000.00, 50, 'New York', 'North America');
INSERT INTO departments (name, budget, head_count, location, region) VALUES ('Marketing', 2000000.00, 20, 'London', 'Europe');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000.00);

INSERT INTO projects (title, description, status, priority) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', 'Active', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Mobile App', 'Develop iOS app', 'Planning', 2);

INSERT INTO project_tasks (project_id, title, details, is_completed) VALUES (1, 'Setup VPC', 'Configure AWS network', FALSE);
INSERT INTO project_tasks (project_id, title, details, is_completed) VALUES (1, 'Data Migration', 'Sync SQL databases', FALSE);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');

INSERT INTO project_assignments (task_id, employee_id, status) VALUES (1, 1, 'In Progress');
INSERT INTO project_assignments (task_id, employee_id, status) VALUES (2, 2, 'Pending');