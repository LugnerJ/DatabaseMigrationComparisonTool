DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 500000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2023-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2023-02-20');

INSERT INTO employee_profiles (employee_id, bio, skills) 
VALUES (1, 'Lead Developer', ARRAY['Java', 'PostgreSQL', 'Docker']);
INSERT INTO employee_profiles (employee_id, bio, skills) 
VALUES (2, 'Frontend Developer', ARRAY['React', 'TypeScript', 'CSS']);

INSERT INTO projects (name, start_date, end_date, status, department_id) 
VALUES ('Migration Project', '2024-01-01', '2024-12-31', 'In Progress', 1);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, description, priority, due_date) 
VALUES (1, 'Setup DB', 'Initialize schema', 1, '2024-02-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) 
VALUES (1, 'Data Migration', 'Migrate old records', 2, '2024-03-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) 
VALUES (1, 'Testing', 'QA phase', 3, '2024-04-01');

INSERT INTO project_tasks (project_id, title, description, priority, due_date) 
VALUES (1, 'Security Audit', 'Review roles', 1, '2024-05-01');

INSERT INTO project_tasks (project_id, title, description, priority, due_date) 
VALUES (1, 'Documentation', 'Write technical specs', 4, '2024-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;

UPDATE projects SET priority_level = 2 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;

INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building F', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building G', 600000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('Alice', 'Johnson', 'alice@corp.com', 2, '2023-03-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('Bob', 'Brown', 'bob@corp.com', 3, '2023-04-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('Charlie', 'Davis', 'charlie@corp.com', 4, '2023-05-01');

UPDATE project_tasks SET completed = TRUE WHERE task_id = 1;

INSERT INTO project_tasks (project_id, title, description, priority, due_date, estimated_hours)
VALUES (1, 'Subtask A', 'Cleanup', 5, '2024-07-01', 10);
INSERT INTO project_tasks (project_id, title, description, priority, due_date, estimated_hours)
VALUES (1, 'Subtask B', 'Verification', 5, '2024-08-01', 20);

UPDATE projects SET status = 'Completed' WHERE project_id = 1;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;

INSERT INTO project_tasks (project_id, title, description, priority, due_date, estimated_hours)
VALUES (1, 'Final Review', 'Management sign-off', 1, '2024-09-01', 5);

UPDATE projects SET priority_level = 3 WHERE project_id = 1;

COMMIT;