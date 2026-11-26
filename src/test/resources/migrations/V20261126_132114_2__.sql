DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    total_spent INTEGER,
    tags TEXT,
    notes TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER DEFAULT 0,
    completion_percentage REAL DEFAULT 0.0,
    repository_url VARCHAR(500)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    category VARCHAR(50),
    complexity_level INTEGER,
    review_status VARCHAR(50),
    attachment_path VARCHAR(500),
    created_by VARCHAR(100),
    last_updated_by VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    visibility_level INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_trail VARCHAR(1000);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('IT', 'Building A', 500000, 'DEPT-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Building B', 100000, 'DEPT-002');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Building C', 250000, 'DEPT-003');

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 'Manager');

INSERT INTO projects (owner_id, title, status, priority) VALUES (1, 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (owner_id, title, status, priority) VALUES (2, 'Recruitment Drive', 'Planning', 2);

INSERT INTO tasks (project_id, assignee_id, task_name, estimated_hours) VALUES (1, 1, 'Setup AWS', 40);
INSERT INTO tasks (project_id, assignee_id, task_name, estimated_hours) VALUES (2, 2, 'Post Job Ads', 20);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Coordinator');

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN is_full_time SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN active_status SET DEFAULT TRUE;

COMMIT;