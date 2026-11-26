DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    content TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (name, budget, internal_code, office_location) VALUES ('Engineering', 500000.00, 'ENG-01', 'Floor 1');
INSERT INTO departments (name, budget, internal_code, office_location) VALUES ('HR', 100000.00, 'HR-01', 'Floor 2');
INSERT INTO employees (first_name, last_name, email, phone_number, emergency_contact) VALUES ('Alice', 'Smith', 'alice@company.com', '555-0101', 'John Smith');
INSERT INTO employees (first_name, last_name, email, phone_number, emergency_contact) VALUES ('Bob', 'Jones', 'bob@company.com', '555-0102', 'Jane Jones');
INSERT INTO projects (title, description, is_confidential, progress_percentage) VALUES ('Data Migration', 'Moving data to cloud', FALSE, 10);
INSERT INTO projects (title, description, is_confidential, progress_percentage) VALUES ('Security Audit', 'Reviewing internal systems', TRUE, 0);
INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) VALUES (1, 'Setup DB', 'done', 1, 10);
INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) VALUES (1, 'Refactor code', 'todo', 2, 40);
INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Initial setup complete', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 2, 'QA Engineer', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;

INSERT INTO departments (name, budget, internal_code, office_location) VALUES ('Marketing', 200000.00, 'MKT-01', 'Floor 3');
INSERT INTO employees (first_name, last_name, email, phone_number, emergency_contact) VALUES ('Charlie', 'Brown', 'charlie@company.com', '555-0103', 'Lucy Brown');
INSERT INTO projects (title, description, is_confidential, progress_percentage) VALUES ('New Website', 'Redesigning portal', FALSE, 50);
INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) VALUES (3, 'Design UI', 'in-progress', 1, 20);
INSERT INTO task_comments (task_id, content, author_id) VALUES (2, 'Waiting for requirements', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (2, 1, 'Project Manager', 200);

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);

UPDATE departments SET budget = budget * 1.1 WHERE id = 1;
UPDATE employees SET is_active = TRUE WHERE id > 0;
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE project_tasks SET status = 'completed' WHERE id = 1;
UPDATE task_comments SET content = 'Archived' WHERE id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN internal_rate NUMERIC(10,2);