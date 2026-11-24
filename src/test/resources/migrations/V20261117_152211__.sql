DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_write_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    head_of_department VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    office_location VARCHAR(200)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT[],
    metadata TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Human Resources', 'HR', 'Bob Jones', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, office_location) VALUES (1, 'John', 'Doe', 'jdoe@example.com', 85000, 'Building A');
INSERT INTO employees (department_id, first_name, last_name, email, salary, office_location) VALUES (1, 'Jane', 'Roe', 'jroe@example.com', 92000, 'Building A');
INSERT INTO projects (project_name, description, manager_id, status) VALUES ('Database Migration', 'Migrate legacy data to Postgres 16', 1, 'active');
INSERT INTO tasks (project_id, assigned_to, task_title, task_details, due_date) VALUES (1, 2, 'Setup Schemas', 'Create initial tables and users', '2023-12-31 17:00:00');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'The schema design is almost finalized');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 2, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ALTER COLUMN office_location SET DEFAULT 'Headquarters';
ALTER TABLE tasks ALTER COLUMN task_details SET DEFAULT 'No details provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'jdoe@example.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jroe@example.com';
UPDATE projects SET internal_code = 'PRJ-001' WHERE project_name = 'Database Migration';
UPDATE departments SET regional_office = 'North America' WHERE code = 'ENG';
UPDATE departments SET regional_office = 'Global' WHERE code = 'HR';
INSERT INTO employees (department_id, first_name, last_name, email, salary, office_location, years_of_experience) VALUES (2, 'Charlie', 'Brown', 'cbrown@example.com', 65000, 'Building B', 5);
INSERT INTO tasks (project_id, assigned_to, task_title, task_details, due_date, estimated_hours_required) VALUES (1, 3, 'Documentation', 'Write the migration documentation', '2024-01-15 12:00:00', 20);
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocation_percentage) VALUES (1, 3, 'Technical Writer', 50);
INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (2, 3, 'I will start on this next week', 'public');
UPDATE tasks SET actual_hours_spent = 5 WHERE task_title = 'Setup Schemas';
UPDATE projects SET project_lead_email = 'jdoe@example.com' WHERE project_name = 'Database Migration';
UPDATE employees SET certifications = 'PMP, CSM' WHERE first_name = 'John';
UPDATE employees SET certifications = 'AWS Architect' WHERE first_name = 'Jane';
UPDATE departments SET slack_channel = '#eng-team' WHERE code = 'ENG';
UPDATE departments SET slack_channel = '#hr-team' WHERE code = 'HR';
ALTER TABLE projects ADD COLUMN tags TEXT[];
UPDATE projects SET tags = ARRAY['infrastructure', 'database', 'migration'];
UPDATE projects SET is_confidential = TRUE WHERE project_name = 'Database Migration';
UPDATE employees SET emergency_contact_name = 'Jane Doe', emergency_contact_number = '555-9999' WHERE email = 'jdoe@example.com';
UPDATE employees SET emergency_contact_name = 'John Roe', emergency_contact_number = '555-8888' WHERE email = 'jroe@example.com';
UPDATE employees SET emergency_contact_name = 'Sally Brown', emergency_contact_number = '555-7777' WHERE email = 'cbrown@example.com';
COMMIT;