DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employee_details(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE users_auth (
    auth_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    hash_password VARCHAR(255) NOT NULL,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Finance', 'Building C', 300000.00);

INSERT INTO employee_details (first_name, last_name, email, department_id, salary_grade) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 5);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 6);

INSERT INTO projects (title, description, start_date, lead_employee_id) VALUES ('Migration Phase 1', 'Database refactoring', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, lead_employee_id) VALUES ('Security Audit', 'Reviewing compliance', '2023-02-01', 2);

INSERT INTO project_tasks (project_id, task_name, priority_level, status) VALUES (1, 'Schema Design', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority_level, status) VALUES (1, 'Data Mapping', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority_level, status) VALUES (2, 'Log Analysis', 1, 'Completed');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Security Analyst', 80);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE users_auth ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'FIN-01' WHERE name = 'Finance';

UPDATE projects SET progress_percentage = 50 WHERE title = 'Migration Phase 1';
UPDATE projects SET progress_percentage = 25 WHERE title = 'Security Audit';

ALTER TABLE employee_details ALTER COLUMN salary_grade SET DEFAULT 1;

INSERT INTO users_auth (username, hash_password) VALUES ('admin_user', 'hashed_val_1');
INSERT INTO users_auth (username, hash_password) VALUES ('analyst_01', 'hashed_val_2');

ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER REFERENCES departments(department_id);

UPDATE projects SET owner_dept_id = 1 WHERE title = 'Migration Phase 1';
UPDATE projects SET owner_dept_id = 1 WHERE title = 'Security Audit';

ALTER TABLE employee_details ADD COLUMN status_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;

UPDATE projects SET priority_label = 'HIGH' WHERE title = 'Migration Phase 1';
UPDATE projects SET priority_label = 'MEDIUM' WHERE title = 'Security Audit';

INSERT INTO employee_details (first_name, last_name, email, department_id, salary_grade) VALUES ('Robert', 'Brown', 'robert.brown@example.com', 3, 4);

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

UPDATE departments SET parent_dept_id = 1 WHERE name = 'Engineering';
UPDATE projects SET progress_percentage = 75 WHERE title = 'Migration Phase 1';

COMMIT;