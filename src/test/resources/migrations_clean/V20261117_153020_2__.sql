DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000, '2019-03-22');
INSERT INTO projects (department_id, title, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 'ACTIVE');
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, priority, completed) VALUES (1, 1, 'Design Schema', 'Create primary table structures', '2023-07-01', 1, TRUE);
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, priority, completed) VALUES (1, 2, 'Setup CI/CD', 'Configure pipeline environments', '2023-08-01', 2, FALSE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50) DEFAULT 'MEDIUM';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN github_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate INTEGER;
INSERT INTO employee_profiles (employee_id, bio, skills, emergency_contact) VALUES (1, 'Experienced developer', 'PostgreSQL, Java, Python', '555-0101');
INSERT INTO employee_profiles (employee_id, bio, skills, emergency_contact) VALUES (2, 'Lead architect', 'Kubernetes, Go, AWS', '555-0102');
INSERT INTO project_members (project_id, employee_id, role, hours_allocated, hourly_rate) VALUES (1, 1, 'Developer', 160, 100);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated, hourly_rate) VALUES (1, 2, 'Lead', 120, 150);
UPDATE departments SET manager_id = 2 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE salary < 100000;
UPDATE project_tasks SET priority = 3 WHERE priority = 1;
UPDATE projects SET progress = 50 WHERE status = 'ACTIVE';
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, priority, completed, estimated_hours) VALUES (1, 1, 'Final Review', 'Complete peer review of all code', '2024-05-30', 1, FALSE, 20);
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, priority, completed, estimated_hours) VALUES (1, 2, 'Deploy', 'Production rollout', '2024-06-01', 1, FALSE, 10);
COMMIT;