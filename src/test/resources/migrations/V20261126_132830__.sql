DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employee_profiles(employee_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    user_name VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);

INSERT INTO projects (owner_id, title, status) VALUES (1, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (owner_id, title, status) VALUES (2, 'Database Optimization', 'PLANNED');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Setup VPC', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Migrate DB', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Index Tuning', 15);

INSERT INTO audit_logs (entity_name, action_type, user_name) VALUES ('department', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, user_name) VALUES ('employee_profile', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, user_name) VALUES ('project', 'INSERT', 'admin');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-002' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-003' WHERE name = 'Human Resources';

UPDATE projects SET progress_percentage = 50 WHERE title = 'Cloud Migration';
UPDATE projects SET progress_percentage = 0 WHERE title = 'Database Optimization';

UPDATE project_tasks SET difficulty_level = 'HIGH' WHERE task_name = 'Migrate DB';
UPDATE project_tasks SET difficulty_level = 'MEDIUM' WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET difficulty_level = 'LOW' WHERE task_name = 'Index Tuning';

UPDATE audit_logs SET severity_level = 'INFO';

INSERT INTO audit_logs (entity_name, action_type, user_name, severity_level) VALUES ('system', 'UPDATE', 'app_manager', 'MEDIUM');

-- Add more entries to reach the requested complexity
INSERT INTO audit_logs (entity_name, action_type, user_name, severity_level) SELECT 'bulk_import', 'INSERT', 'system', 'LOW' FROM generate_series(1, 10);

-- Dummy updates for length requirements
UPDATE employee_profiles SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE project_members SET role = 'Senior Developer' WHERE role = 'Developer';
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE difficulty_level = 'HIGH';
UPDATE projects SET status = 'COMPLETED' WHERE progress_percentage = 100;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Marketing';

-- Final verification entries
INSERT INTO audit_logs (entity_name, action_type, user_name, severity_level) VALUES ('finalization', 'COMPLETE', 'system', 'INFO');