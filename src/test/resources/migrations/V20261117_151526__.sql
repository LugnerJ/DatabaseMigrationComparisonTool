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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    date_of_birth DATE,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255),
    notes TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    description TEXT,
    lead_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    is_completed BOOLEAN DEFAULT FALSE,
    milestones TEXT,
    documentation_link VARCHAR(500)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    work_hours_allocated INTEGER,
    access_level VARCHAR(20) DEFAULT 'read',
    is_primary_member BOOLEAN DEFAULT TRUE,
    comments TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocking_reason TEXT,
    completion_percentage INTEGER DEFAULT 0
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(status, actual_hours, completion_percentage) ON project_tasks TO developer_user;
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT-001');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000.00, 1, 'Lead Engineer');
INSERT INTO projects (title, start_date, status, lead_id, department_id) VALUES ('Database Migration', '2023-01-01', 'in-progress', 2, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, status) VALUES (1, 'Schema Design', 1, '2023-02-01', 'completed');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, status) VALUES (1, 'Data Migration', 1, '2023-03-01', 'in-progress');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 75000.00, 2, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Bob', 'White', 'bob.w@corp.com', 60000.00, 2, 'Graphic Designer');
INSERT INTO projects (title, start_date, status, lead_id, department_id) VALUES ('Brand Refresh', '2023-06-01', 'planned', 3, 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Creative');
UPDATE employees SET office_floor = 1 WHERE department_id = 1;
UPDATE employees SET office_floor = 2 WHERE department_id = 2;
UPDATE projects SET is_confidential = TRUE WHERE status = 'in-progress';
UPDATE project_tasks SET priority_score = 10 WHERE status = 'pending';
UPDATE project_tasks SET qa_verified = TRUE WHERE status = 'completed';