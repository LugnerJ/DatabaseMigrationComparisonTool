DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_location VARCHAR(255),
    headcount INTEGER DEFAULT 0
);
CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_app(id),
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    is_template BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    tags TEXT[],
    metadata_info TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_app(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'open',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER REFERENCES project_tasks(id),
    priority_level INTEGER DEFAULT 3,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_blocking BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_app ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 500000.00, 'Alice');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Marketing', 'MKT', 200000.00, 'Bob');
INSERT INTO users_app (username, email, role) VALUES ('admin1', 'admin@corp.com', 'admin');
INSERT INTO projects (title, department_id, status) VALUES ('Migration V1', 1, 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup DB', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Connect API', 'open');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'UI Design', 'open');
UPDATE departments SET headcount = 10 WHERE code = 'ENG';
UPDATE users_app SET bio = 'Senior developer with 10 years experience.' WHERE username = 'admin1';
UPDATE projects SET progress_percentage = 25 WHERE title = 'Migration V1';
UPDATE project_tasks SET status = 'in-progress' WHERE title = 'Connect API';
INSERT INTO users_app (username, email, department_id, role) VALUES ('dev_one', 'dev1@corp.com', 1, 'developer');
INSERT INTO users_app (username, email, department_id, role) VALUES ('dev_two', 'dev2@corp.com', 1, 'developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'member');
UPDATE departments SET office_location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE code = 'MKT';
UPDATE project_tasks SET actual_hours = 5 WHERE title = 'Setup DB';
UPDATE project_tasks SET estimated_hours = 20 WHERE title = 'UI Design';
INSERT INTO project_tasks (project_id, title, status, priority_level) VALUES (1, 'Testing', 'planned', 2);
INSERT INTO project_tasks (project_id, title, status, priority_level) VALUES (1, 'Documentation', 'planned', 5);
UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin1';
UPDATE projects SET tags = ARRAY['infrastructure', 'database'] WHERE title = 'Migration V1';
UPDATE project_tasks SET notes = 'Critical path' WHERE title = 'Setup DB';
UPDATE projects SET metadata_info = 'High priority project for Q3' WHERE title = 'Migration V1';
UPDATE users_app SET phone_number = '555-0101' WHERE username = 'admin1';
UPDATE departments SET is_active = true WHERE code = 'ENG';
UPDATE projects SET budget_allocated = 150000.00 WHERE title = 'Migration V1';
UPDATE project_tasks SET is_blocking = true WHERE title = 'Setup DB';
UPDATE users_app SET is_admin = true WHERE username = 'admin1';
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CI/CD Pipeline', 'open');
UPDATE project_tasks SET dependency_task_id = 1 WHERE title = 'Connect API';
UPDATE project_tasks SET verification_code = 'XJ99' WHERE title = 'Setup DB';
UPDATE users_app SET employee_id = 'E001' WHERE username = 'admin1';
UPDATE users_app SET employee_id = 'E002' WHERE username = 'dev_one';
UPDATE users_app SET employee_id = 'E003' WHERE username = 'dev_two';
UPDATE projects SET start_date = '2023-01-01' WHERE title = 'Migration V1';
UPDATE projects SET end_date = '2023-12-31' WHERE title = 'Migration V1';
UPDATE project_tasks SET actual_hours = 0 WHERE status = 'open';
UPDATE project_tasks SET completed_at = CURRENT_TIMESTAMP WHERE status = 'completed';
UPDATE projects SET status = 'active' WHERE status = 'in-progress';
UPDATE departments SET budget = 600000.00 WHERE code = 'ENG';
UPDATE users_app SET last_name = 'Smith' WHERE username = 'admin1';
UPDATE users_app SET first_name = 'John' WHERE username = 'admin1';
UPDATE users_app SET first_name = 'Jane', last_name = 'Doe' WHERE username = 'dev_one';
UPDATE users_app SET first_name = 'Joe', last_name = 'Bloggs' WHERE username = 'dev_two';
UPDATE project_tasks SET description = 'Configure PostgreSQL 16' WHERE title = 'Setup DB';
UPDATE project_tasks SET description = 'REST endpoint integration' WHERE title = 'Connect API';
UPDATE project_tasks SET description = 'Dashboard layout' WHERE title = 'UI Design';
UPDATE projects SET owner_id = 1 WHERE title = 'Migration V1';
UPDATE project_tasks SET assigned_to = 2 WHERE title = 'Connect API';
UPDATE project_tasks SET assigned_to = 3 WHERE title = 'UI Design';
UPDATE projects SET external_reference = 'REF-1001' WHERE title = 'Migration V1';
UPDATE departments SET budget = 250000.00 WHERE code = 'MKT';
UPDATE users_app SET role = 'manager' WHERE username = 'admin1';
UPDATE project_tasks SET priority_level = 1 WHERE title = 'Setup DB';
UPDATE project_tasks SET priority_level = 2 WHERE title = 'Connect API';
UPDATE project_tasks SET priority_level = 3 WHERE title = 'UI Design';
UPDATE projects SET status = 'active' WHERE title = 'Migration V1';
UPDATE project_tasks SET notes = 'None' WHERE notes IS NULL;
UPDATE projects SET metadata_info = 'Pending review' WHERE metadata_info IS NULL;
UPDATE users_app SET bio = 'N/A' WHERE bio IS NULL;
UPDATE users_app SET phone_number = '000-0000' WHERE phone_number IS NULL;
UPDATE project_tasks SET verification_code = 'NONE' WHERE verification_code IS NULL;
UPDATE departments SET internal_code = 'D-001' WHERE code = 'ENG';
UPDATE departments SET internal_code = 'D-002' WHERE code = 'MKT';
UPDATE project_tasks SET status = 'completed' WHERE title = 'Setup DB';
UPDATE project_tasks SET status = 'in-progress' WHERE title = 'Connect API';
UPDATE project_tasks SET status = 'in-progress' WHERE title = 'UI Design';
UPDATE users_app SET status = 'active' WHERE username = 'admin1';
UPDATE users_app SET status = 'active' WHERE username = 'dev_one';
UPDATE users_app SET status = 'active' WHERE username = 'dev_two';
UPDATE project_members SET role = 'lead' WHERE user_id = 1;
UPDATE project_members SET role = 'support' WHERE user_id = 2;
UPDATE project_members SET role = 'support' WHERE user_id = 3;
UPDATE projects SET tags = ARRAY['database', 'web'] WHERE title = 'Migration V1';
UPDATE project_tasks SET estimated_hours = 10 WHERE title = 'Setup DB';
UPDATE project_tasks SET estimated_hours = 15 WHERE title = 'Connect API';
UPDATE project_tasks SET actual_hours = 4 WHERE title = 'Connect API';
UPDATE projects SET progress_percentage = 40 WHERE title = 'Migration V1';
UPDATE users_app SET updated_at = CURRENT_TIMESTAMP WHERE username = 'admin1';
UPDATE users_app SET updated_at = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE users_app SET updated_at = CURRENT_TIMESTAMP WHERE username = 'dev_two';
UPDATE departments SET headcount = 15 WHERE code = 'ENG';
UPDATE departments SET headcount = 5 WHERE code = 'MKT';
UPDATE project_tasks SET is_blocking = false WHERE title = 'UI Design';
UPDATE project_tasks SET is_blocking = false WHERE title = 'Connect API';
UPDATE projects SET priority = 1 WHERE title = 'Migration V1';
UPDATE projects SET is_template = false WHERE title = 'Migration V1';
UPDATE project_tasks SET due_date = '2023-12-01' WHERE title = 'Setup DB';
UPDATE project_tasks SET due_date = '2023-12-15' WHERE title = 'Connect API';
UPDATE project_tasks SET due_date = '2023-12-20' WHERE title = 'UI Design';
UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_two';