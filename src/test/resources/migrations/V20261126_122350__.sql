DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user_v1;
CREATE USER application_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_profiles(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employee_profiles(id),
    due_date TIMESTAMP,
    priority INTEGER,
    complexity_score INTEGER,
    notes TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user_v1;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000.00, 'San Francisco');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Senior Developer');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Developer');
INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate all servers to AWS', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Setup VPC', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Configure RDS', 2, 2);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Backend Developer', 80);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN total_estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 1500000.00, 'Chicago', 'SLS-001');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, job_title, office_building) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 'Manager', 'Building A');
INSERT INTO projects (title, description, status, priority_level) VALUES ('Q4 Sales Drive', 'Boost regional sales', 'Planned', 1);
UPDATE employee_profiles SET salary = 95000 WHERE first_name = 'Alice';
UPDATE employee_profiles SET salary = 75000 WHERE first_name = 'Bob';
UPDATE projects SET total_estimated_hours = 400 WHERE title = 'Cloud Migration';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Configure RDS';
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 3, 'Campaign Lead', 50);
-- Additional structural integrity placeholder
ALTER TABLE projects ALTER COLUMN description TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN notes TYPE VARCHAR(2000);
ALTER TABLE employee_profiles ALTER COLUMN job_title SET DEFAULT 'Associate';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
-- Final cleanup of indexes/constraints is handled by table creation logic
SELECT count(*) FROM departments;
SELECT count(*) FROM employee_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;