DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;
CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    region VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE,
    location_id INT REFERENCES locations(location_id),
    head_count INT DEFAULT 0,
    budget NUMERIC(15, 2),
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    position_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    priority INT,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT,
    progress_percentage INT DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;
GRANT SELECT ON TABLE locations TO auditor_user;
GRANT SELECT ON TABLE departments TO auditor_user;
GRANT SELECT ON TABLE employees TO auditor_user;
GRANT SELECT ON TABLE projects TO auditor_user;
GRANT SELECT ON TABLE tasks TO auditor_user;
INSERT INTO locations (name, address, region) VALUES ('HQ North', '123 Main St', 'North');
INSERT INTO locations (name, address, region) VALUES ('HQ South', '456 Second St', 'South');
INSERT INTO departments (name, code, location_id, budget) VALUES ('Engineering', 'ENG-01', 1, 5000000.00);
INSERT INTO departments (name, code, location_id, budget) VALUES ('Human Resources', 'HR-01', 1, 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, position_title) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 1, 95000.00, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, position_title) VALUES ('Bob', 'Jones', 'bob.j@corp.com', 1, 85000.00, 'Junior Engineer');
INSERT INTO projects (title, description, start_date, manager_id, priority, status) VALUES ('Migrate Database', 'Moving legacy data to PG16', '2024-01-01', 1, 1, 'In Progress');
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, estimated_hours, progress_percentage) VALUES (1, 'Schema Design', 'Define table structures', '2024-02-01', 2, 40, 50);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, estimated_hours, progress_percentage) VALUES (1, 'User Migration', 'Create new login entities', '2024-02-15', 2, 20, 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Looks good so far.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Pending credentials.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE locations ADD COLUMN country VARCHAR(100);
ALTER TABLE locations ADD COLUMN building_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_allocation_percent INT DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN report_to_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN position_title SET DEFAULT 'Junior Staff';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Draft';
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'Low';
ALTER TABLE departments ALTER COLUMN is_remote_friendly SET DEFAULT TRUE;
ALTER TABLE locations ALTER COLUMN country SET DEFAULT 'USA';
ALTER TABLE task_comments ALTER COLUMN is_private SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN access_level SET DEFAULT 'Read-Only';
INSERT INTO employees (first_name, last_name, email, department_id, salary, position_title) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 2, 60000.00, 'HR Assistant');
INSERT INTO employees (first_name, last_name, email, department_id, salary, position_title) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 1, 110000.00, 'Senior Lead Engineer');
INSERT INTO departments (name, code, location_id, budget, contact_email) VALUES ('Finance', 'FIN-01', 2, 750000.00, 'finance@corp.com');
INSERT INTO locations (name, address, region, country) VALUES ('HQ West', '789 West Ave', 'West', 'Canada');
INSERT INTO projects (title, description, start_date, manager_id, priority, status, internal_code) VALUES ('Global Expansion', 'Setting up west region', '2024-03-01', 3, 2, 'Planning', 'EXP-2024');
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, estimated_hours, progress_percentage, severity_level) VALUES (2, 'Local Tax Review', 'Ensure legal compliance', '2024-04-01', 3, 80, 0, 'High');
INSERT INTO task_comments (task_id, author_id, comment_text, is_private) VALUES (3, 3, 'Urgent request.', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_name, access_level) VALUES (2, 3, 'Analyst', 'Admin');