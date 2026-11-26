DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    head_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    internal_reference_id UUID DEFAULT gen_random_uuid()
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    role_title VARCHAR(150),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_phone VARCHAR(50),
    office_room_number VARCHAR(20),
    manager_id INTEGER REFERENCES employees(id),
    access_level INTEGER DEFAULT 1,
    last_login_date TIMESTAMP,
    skills TEXT[]
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES employees(id),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 3,
    confidentiality_level VARCHAR(20),
    estimated_hours INTEGER,
    total_spent_hours INTEGER DEFAULT 0,
    technical_stack TEXT[],
    repo_url VARCHAR(500),
    is_archived BOOLEAN DEFAULT FALSE,
    documentation_link VARCHAR(500)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    difficulty_score INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    task_type VARCHAR(50),
    milestone_name VARCHAR(100),
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, code, description, budget) VALUES ('Engineering', 'ENG-01', 'Software Development Division', 5000000.00);
INSERT INTO departments (name, code, description, budget) VALUES ('HR', 'HR-01', 'Human Resources Department', 1200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 92000, 'Lead Developer');

INSERT INTO projects (title, owner_id, status, priority_level, total_spent_hours) VALUES ('Migration Project', 2, 'active', 1, 120);

INSERT INTO project_tasks (project_id, assigned_to, task_name, difficulty_score) VALUES (1, 1, 'Database Schema Design', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, difficulty_score) VALUES (1, 2, 'Data Migration Scripting', 8);

UPDATE employees SET salary = salary + 5000 WHERE role_title = 'Senior Engineer';
UPDATE projects SET status = 'in_progress' WHERE status = 'active';
UPDATE project_tasks SET completion_percentage = 50 WHERE task_name = 'Database Schema Design';