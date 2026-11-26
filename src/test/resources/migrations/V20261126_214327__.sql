DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    department_id INTEGER REFERENCES departments(id),
    role TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status TEXT,
    lead_user_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    status TEXT,
    assigned_user_id INTEGER REFERENCES users(id),
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    hours_worked NUMERIC(5, 2),
    work_date DATE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_in_project TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON time_entries TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Engineering', 500000.00, 'John Doe', 'Building A');
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Sales', 250000.00, 'Jane Smith', 'Building B');
INSERT INTO users (username, email, first_name, last_name, department_id, role) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1, 'Manager');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, lead_user_id) VALUES ('Migration Project', 'Updating database schema', '2023-01-01', '2024-12-31', 100000.00, 'In Progress', 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours, status, assigned_user_id, due_date) VALUES (1, 'Schema Design', 1, 40, 'Completed', 1, '2023-02-01');
INSERT INTO tasks (project_id, title, priority, estimated_hours, status, assigned_user_id, due_date) VALUES (1, 'Data Migration', 2, 80, 'Pending', 1, '2023-03-01');
INSERT INTO time_entries (task_id, user_id, hours_worked, work_date, description) VALUES (1, 1, 8.5, '2023-01-15', 'Initial design phase');
INSERT INTO time_entries (task_id, user_id, hours_worked, work_date, description) VALUES (1, 1, 7.0, '2023-01-16', 'Refining table structures');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead Developer');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
UPDATE tasks SET priority = 1 WHERE priority = 0;
UPDATE users SET role = 'Admin' WHERE username = 'jdoe';
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Marketing', 150000.00, 'Alice Brown', 'Building C');
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Human Resources', 100000.00, 'Bob White', 'Building A');
INSERT INTO users (username, email, first_name, last_name, department_id, role) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 2, 'Sales Lead');
INSERT INTO users (username, email, first_name, last_name, department_id, role) VALUES ('bwhite', 'bwhite@example.com', 'Bob', 'White', 4, 'HR Manager');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, lead_user_id) VALUES ('Q3 Campaign', 'Marketing reach', '2023-07-01', '2023-09-30', 50000.00, 'Planned', 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours, status, assigned_user_id, due_date) VALUES (2, 'Market Research', 3, 20, 'Pending', 2, '2023-07-15');
INSERT INTO time_entries (task_id, user_id, hours_worked, work_date, description) VALUES (2, 2, 4.0, '2023-07-02', 'Meeting with stakeholders');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 2, 'Marketing Lead');
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Proposed';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE time_entries ALTER COLUMN work_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
UPDATE users SET phone_number = '555-0101' WHERE username = 'jdoe';
UPDATE users SET phone_number = '555-0102' WHERE username = 'asmith';
UPDATE users SET phone_number = '555-0103' WHERE username = 'bwhite';
UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'SAL-001' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-001' WHERE name = 'Human Resources';
UPDATE tasks SET complexity_score = 5 WHERE title = 'Schema Design';
UPDATE tasks SET complexity_score = 10 WHERE title = 'Data Migration';
UPDATE tasks SET complexity_score = 3 WHERE title = 'Market Research';
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN employment_date DATE;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE time_entries ADD COLUMN approved_by INTEGER;
ALTER TABLE departments ADD COLUMN region TEXT;
UPDATE departments SET region = 'North America' WHERE name IN ('Engineering', 'Sales');
UPDATE departments SET region = 'Europe' WHERE name IN ('Marketing', 'Human Resources');
UPDATE projects SET priority_level = 'High' WHERE status = 'Active';
UPDATE projects SET priority_level = 'Medium' WHERE status = 'Planned';
UPDATE tasks SET category = 'Development' WHERE title LIKE '%Schema%';
UPDATE tasks SET category = 'Operations' WHERE title LIKE '%Data%';
UPDATE tasks SET category = 'Analysis' WHERE title LIKE '%Market%';
UPDATE users SET employment_date = '2020-01-01' WHERE username = 'jdoe';
UPDATE users SET employment_date = '2021-05-15' WHERE username = 'asmith';
UPDATE users SET employment_date = '2019-11-20' WHERE username = 'bwhite';
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE time_entries ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE project_assignments SET is_lead = TRUE WHERE role_in_project = 'Lead Developer';
UPDATE projects SET risk_factor = 2 WHERE status = 'Active';
UPDATE projects SET risk_factor = 1 WHERE status = 'Planned';
UPDATE tasks SET dependencies = 'None' WHERE priority = 1;
UPDATE tasks SET dependencies = 'Task 1' WHERE priority = 2;
UPDATE tasks SET dependencies = 'None' WHERE priority = 3;
UPDATE time_entries SET is_billable = FALSE WHERE description LIKE '%Meeting%';
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN subtasks TEXT[];
UPDATE users SET salary_grade = 5 WHERE role = 'Admin';
UPDATE users SET salary_grade = 4 WHERE role = 'Manager';
UPDATE users SET salary_grade = 3 WHERE role = 'Sales Lead';
UPDATE departments SET tax_id = 'TAX-12345' WHERE name = 'Engineering';
UPDATE departments SET tax_id = 'TAX-67890' WHERE name = 'Sales';
UPDATE departments SET tax_id = 'TAX-11223' WHERE name = 'Marketing';
UPDATE departments SET tax_id = 'TAX-44556' WHERE name = 'Human Resources';
UPDATE projects SET tags = ARRAY['Internal', 'High-Priority'] WHERE title = 'Migration Project';
UPDATE projects SET tags = ARRAY['Client', 'New'] WHERE title = 'Q3 Campaign';
UPDATE tasks SET subtasks = ARRAY['Sub1', 'Sub2'] WHERE title = 'Schema Design';
UPDATE tasks SET subtasks = ARRAY['Sub1'] WHERE title = 'Data Migration';
UPDATE tasks SET subtasks = ARRAY['Research', 'Reporting'] WHERE title = 'Market Research';