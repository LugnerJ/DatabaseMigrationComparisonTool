DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    completed_hours INTEGER,
    status VARCHAR(50),
    due_date DATE
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2022-05-10', 60000, 'Analyst');

INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Alpha', 'Core infrastructure', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Beta', 'Market launch', '2023-02-01', 2, 2);

INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (2, 3, 'Lead');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, status, due_date) VALUES (1, 'Design', 40, 40, 'Finished', '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, status, due_date) VALUES (1, 'Development', 120, 80, 'In Progress', '2023-04-01');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, status, due_date) VALUES (2, 'Research', 20, 20, 'Finished', '2023-03-01');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT INSERT, UPDATE ON projects, project_tasks, project_members TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;

UPDATE projects SET budget_limit = 50000 WHERE id = 1;
UPDATE projects SET budget_limit = 20000 WHERE id = 2;

UPDATE project_tasks SET priority = 'High' WHERE status = 'In Progress';
UPDATE project_tasks SET priority = 'Low' WHERE status = 'Finished';

UPDATE project_members SET access_level = 'Admin' WHERE role_in_project = 'Lead';
UPDATE project_members SET access_level = 'User' WHERE role_in_project = 'Contributor';

COMMIT;