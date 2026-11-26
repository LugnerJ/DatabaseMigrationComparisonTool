DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    owner_id INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_complexity INTEGER DEFAULT 5,
    task_type VARCHAR(50),
    task_description TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS internal_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS division_name VARCHAR(100);

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_owner ON projects(owner_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);

INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Engineering', 'ENG-001', 'Floor 1', 500000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Design', 'DSN-002', 'Floor 2', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'john@example.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'jane@example.com', 2, 'Lead Designer');

INSERT INTO projects (title, start_date, owner_id, status) VALUES ('Database Migration', '2023-10-01', 1, 'active');

INSERT INTO project_tasks (project_id, assigned_to, task_name, is_completed, task_description) VALUES (1, 1, 'Setup Schemas', TRUE, 'Base structure creation');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good so far.');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS performance_rating INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER DEFAULT 1;

INSERT INTO departments (name, code) VALUES ('HR', 'HR-003');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT-004');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS-005');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN-006');
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL-007');
INSERT INTO departments (name, code) VALUES ('Support', 'SPT-008');
INSERT INTO departments (name, code) VALUES ('IT', 'IT-009');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS-010');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blockers TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_comment_author ON task_comments(author_id);