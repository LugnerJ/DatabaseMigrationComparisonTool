DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role TEXT,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, INSERT ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN client_email TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_conference_room BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE;
ALTER TABLE project_assignments ADD COLUMN leave_at DATE;
ALTER TABLE project_assignments ADD COLUMN primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INTEGER;

INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, location) VALUES ('Finance', 'FIN', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SLS', 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Edward', 'Norton', 'edward@company.com', 4);

INSERT INTO projects (title, status, budget) VALUES ('Migration Alpha', 'Active', 50000.00);
INSERT INTO projects (title, status, budget) VALUES ('Cloud Shift', 'Planned', 75000.00);
INSERT INTO projects (title, status, budget) VALUES ('Database Overhaul', 'Active', 120000.00);
INSERT INTO projects (title, status, budget) VALUES ('Security Audit', 'Completed', 20000.00);
INSERT INTO projects (title, status, budget) VALUES ('Frontend Update', 'Active', 45000.00);

INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'User Migration Script', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Backup Validation', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Index Optimization', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'Button Styling', 4);