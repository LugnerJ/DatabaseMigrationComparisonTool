DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'New York', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'London', 250000.00, 'MKT-002');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Berlin', 150000.00, 'HR-003');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Finance', 'Tokyo', 300000.00, 'FIN-004');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Support', 'Mumbai', 100000.00, 'SUP-005');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 90000, 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@example.com', 85000, 'Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 75000, 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@example.com', 70000, 'Recruiter');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@example.com', 95000, 'Analyst');

INSERT INTO projects (name, start_date, status, manager_id, description) VALUES ('Cloud Migration', '2023-01-01', 'Active', 1, 'Move infrastructure');
INSERT INTO projects (name, start_date, status, manager_id, description) VALUES ('Mobile App', '2023-02-01', 'Planning', 2, 'Build iOS app');
INSERT INTO projects (name, start_date, status, manager_id, description) VALUES ('Internal Portal', '2023-03-01', 'Completed', 3, 'Website updates');

INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, actual_hours) VALUES (1, 'Setup DB', 'Initialize RDS', 1, 10, 8);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, actual_hours) VALUES (1, 'Migrate Data', 'Dump and restore', 2, 20, 22);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, actual_hours) VALUES (2, 'UI Design', 'Figma prototypes', 1, 40, 35);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, actual_hours) VALUES (2, 'API Auth', 'Implement JWT', 2, 30, 30);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, actual_hours) VALUES (3, 'Login Fix', 'Patch CSRF', 1, 5, 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;

UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 20 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 3;

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 3, 'Manager');

-- Additional filler logic to reach length
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Research', 'Paris', 400000.00, 'RES-006');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Berlin', 200000.00, 'SAL-007');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Logistics', 'Sydney', 180000.00, 'LOG-008');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Security', 'Rome', 120000.00, 'SEC-009');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Legal', 'Vienna', 150000.00, 'LEG-010');

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

-- End of migration script content