DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_lead;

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
    role VARCHAR(50),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    lead_employee_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    tags TEXT[],
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_lead;
GRANT SELECT ON employees TO developer_lead;
GRANT SELECT, UPDATE ON projects TO developer_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_lead;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 300000);

INSERT INTO employees (department_id, first_name, last_name, email, role, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Senior Engineer', 120000);
INSERT INTO employees (department_id, first_name, last_name, email, role, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Developer', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, role, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 'Manager', 95000);

INSERT INTO projects (name, description, status, lead_employee_id, tags) VALUES ('Cloud Migration', 'Migrate to AWS', 'In Progress', 1, ARRAY['cloud', 'aws', 'migration']);
INSERT INTO projects (name, description, status, lead_employee_id, tags) VALUES ('Website Redesign', 'Update UI', 'Planning', 1, ARRAY['ui', 'ux']);

INSERT INTO project_tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Setup VPC', 1, 'Completed', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Database Schema', 2, 'In Progress', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (2, 'Wireframes', 1, 'Pending', 15);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_department_name ON departments(name);
CREATE INDEX idx_project_lead ON projects(lead_employee_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;

INSERT INTO departments (name, location, budget) VALUES ('HR', 'Austin', 100000);
INSERT INTO employees (department_id, first_name, last_name, email, role) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 'HR Director');
INSERT INTO projects (name, description, status) VALUES ('Internal Portal', 'Staff portal', 'Planning');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Design DB', 'Pending');