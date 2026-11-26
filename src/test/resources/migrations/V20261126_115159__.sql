DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS service_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_by INTEGER REFERENCES employees(id),
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_user;
GRANT SELECT, INSERT, UPDATE ON task_history TO service_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 2, 85000);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'Active', 1);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Server Setup', 20);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting setup', 1);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');
UPDATE departments SET location = 'Remote' WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_name = 'Cloud Migration';
UPDATE tasks SET description = 'Complete base environment' WHERE title = 'Server Setup';
UPDATE task_comments SET comment_text = 'Update status' WHERE id = 1;
UPDATE project_assignments SET role = 'Senior Lead' WHERE employee_id = 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@example.com', 3, 60000);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Team Building', '2023-06-01', 'Planned', 3);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Book Venue', 5);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Looking for places', 2);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 2, 'Coordinator');
UPDATE departments SET budget = 120000 WHERE name = 'HR';
UPDATE employees SET salary = 65000 WHERE email = 'alice@example.com';
UPDATE projects SET priority = 2 WHERE project_name = 'Team Building';
UPDATE tasks SET complexity_score = 1 WHERE title = 'Book Venue';
UPDATE task_comments SET is_flagged = TRUE WHERE id = 2;
UPDATE project_assignments SET allocation_percentage = 50 WHERE employee_id = 2;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN entry_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE task_history ADD COLUMN summary_note TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
INSERT INTO departments (name, budget, location) VALUES ('IT Support', 200000, 'Austin');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob@example.com', 4, 70000);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Helpdesk Upgrade', '2023-08-01', 'Planning', 2);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (3, 'Review Tickets', 10);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Tickets are high', 3);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 3, 'Technician');
UPDATE departments SET head_count_target = 10 WHERE name = 'IT Support';
UPDATE employees SET entry_level = 'Mid' WHERE email = 'bob@example.com';
UPDATE projects SET cost_center = 'IT-101' WHERE project_name = 'Helpdesk Upgrade';
UPDATE tasks SET severity = 'High' WHERE title = 'Review Tickets';
UPDATE task_comments SET reaction_count = 5 WHERE id = 3;
UPDATE project_assignments SET start_date = CURRENT_DATE WHERE employee_id = 3;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verified_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN actor_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN active_until DATE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Miami');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'charlie@example.com', 5, 95000);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Q4 Targets', '2023-10-01', 'Not Started', 1);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (4, 'Client Outreach', 40);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Focus on leads', 1);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 4, 'Sales Lead');
UPDATE departments SET website_url = 'sales.company.com' WHERE name = 'Sales';
UPDATE employees SET office_building = 'Building A' WHERE email = 'charlie@example.com';
UPDATE projects SET version_number = '1.0.0' WHERE project_name = 'Q4 Targets';
UPDATE tasks SET verified_by_manager = TRUE WHERE title = 'Client Outreach';
UPDATE task_comments SET visibility_level = 'Public' WHERE id = 4;
UPDATE project_assignments SET active_until = '2023-12-31' WHERE employee_id = 1;
ALTER TABLE task_history ALTER COLUMN actor_ip_address TYPE VARCHAR(45);
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 'Medium';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;