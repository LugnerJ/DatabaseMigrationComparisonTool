DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_level INTEGER DEFAULT 1,
    performance_rating INTEGER,
    metadata_info TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employee_profiles(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER,
    status_code VARCHAR(20),
    project_type VARCHAR(50),
    archive_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    task_name VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    tags TEXT[],
    review_status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employee_profiles TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Design', 'DES', 'Building B', 200000.00);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, hire_date) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22');
INSERT INTO projects (owner_id, title, description, start_date, status_code) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers', '2023-01-01', 'IN_PROGRESS');
INSERT INTO projects (owner_id, title, description, start_date, status_code) VALUES (2, 'Brand Redesign', 'New corporate identity', '2023-02-01', 'PLANNED');
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours) VALUES (1, 'Setup VPC', '2023-02-01', 40);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours) VALUES (1, 'Database Migration', '2023-03-01', 80);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours) VALUES (2, 'Logo Concepts', '2023-02-15', 20);
UPDATE projects SET budget_estimate = 75000.00 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_estimate = 30000.00 WHERE title = 'Brand Redesign';
UPDATE employee_profiles SET salary = 95000 WHERE first_name = 'John';
UPDATE employee_profiles SET salary = 85000 WHERE first_name = 'Jane';
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Lead Designer');
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_name = 'Database Migration';
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_name = 'Logo Concepts';
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER REFERENCES employee_profiles(id);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employee_profiles(id);
INSERT INTO departments (name, code, office_location) VALUES ('Operations', 'OPS', 'Building C');
UPDATE departments SET internal_notes = 'Core infrastructure support' WHERE code = 'ENG';
UPDATE projects SET completion_percentage = 25 WHERE title = 'Cloud Migration';
UPDATE project_tasks SET review_status = 'PENDING' WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET review_status = 'IN_PROGRESS' WHERE task_name = 'Database Migration';
UPDATE project_tasks SET review_status = 'NOT_STARTED' WHERE task_name = 'Logo Concepts';
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES employee_profiles(id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE title = 'Cloud Migration';
UPDATE projects SET archive_status = FALSE WHERE status_code = 'IN_PROGRESS';
INSERT INTO employee_profiles (department_id, first_name, last_name, email) VALUES (3, 'Admin', 'User', 'admin@corp.com');
UPDATE employee_profiles SET performance_rating = 5 WHERE first_name = 'John';
UPDATE employee_profiles SET performance_rating = 4 WHERE first_name = 'Jane';
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employee_profiles(id);
UPDATE departments SET primary_contact_id = 1 WHERE code = 'ENG';
UPDATE departments SET primary_contact_id = 2 WHERE code = 'DES';
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employee_profiles(id);
UPDATE projects SET project_lead_id = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET project_lead_id = 2 WHERE title = 'Brand Redesign';
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
UPDATE project_members SET hours_allocated = 100 WHERE role_name = 'Lead Developer';
UPDATE project_members SET hours_allocated = 80 WHERE role_name = 'Lead Designer';
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
UPDATE employee_profiles SET certification_level = 'Senior' WHERE last_name = 'Doe';
UPDATE employee_profiles SET certification_level = 'Associate' WHERE last_name = 'Smith';
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
UPDATE project_tasks SET severity_score = 5 WHERE task_name = 'Database Migration';
UPDATE project_tasks SET severity_score = 2 WHERE task_name = 'Setup VPC';
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(20);
UPDATE projects SET billing_code = 'B-100' WHERE title = 'Cloud Migration';
UPDATE projects SET billing_code = 'B-200' WHERE title = 'Brand Redesign';
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Security Audit', 'Review firewall settings', 15);
UPDATE project_tasks SET actual_hours = 5 WHERE task_name = 'Security Audit';
ALTER TABLE employee_profiles ADD COLUMN access_role VARCHAR(50);
UPDATE employee_profiles SET access_role = 'ADMIN' WHERE first_name = 'John';
UPDATE employee_profiles SET access_role = 'USER' WHERE first_name = 'Jane';
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
UPDATE departments SET cost_center_id = 'CC-101' WHERE code = 'ENG';
UPDATE departments SET cost_center_id = 'CC-202' WHERE code = 'DES';
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
UPDATE projects SET phase_name = 'DEVELOPMENT' WHERE title = 'Cloud Migration';
UPDATE projects SET phase_name = 'PLANNING' WHERE title = 'Brand Redesign'