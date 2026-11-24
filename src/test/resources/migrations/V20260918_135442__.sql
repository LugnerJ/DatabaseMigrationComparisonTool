DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 300000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'White', 'bob.white@corp.com', 65000, 3);

INSERT INTO projects (title, status, manager_id, start_date, description) VALUES ('Cloud Migration', 'Active', 1, '2023-01-01', 'Migrating legacy systems to cloud');
INSERT INTO projects (title, status, manager_id, start_date, description) VALUES ('Mobile App Redesign', 'Active', 2, '2023-02-15', 'Updating UI/UX for mobile app');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');

INSERT INTO project_tasks (project_id, title, priority, is_completed, due_date, assigned_to) VALUES (1, 'Setup VPC', 3, TRUE, '2023-03-01', 1);
INSERT INTO project_tasks (project_id, title, priority, is_completed, due_date, assigned_to) VALUES (1, 'Data Migration', 2, FALSE, '2023-06-01', 2);
INSERT INTO project_tasks (project_id, title, priority, is_completed, due_date, assigned_to) VALUES (2, 'Wireframes', 1, TRUE, '2023-03-15', 3);
INSERT INTO project_tasks (project_id, title, priority, is_completed, due_date, assigned_to) VALUES (2, 'API Integration', 2, FALSE, '2023-08-01', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'DSN01' WHERE name = 'Design';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';

UPDATE project_tasks SET estimated_hours = 40, complexity_score = 5 WHERE title = 'Setup VPC';
UPDATE project_tasks SET estimated_hours = 120, complexity_score = 8 WHERE title = 'Data Migration';
UPDATE project_tasks SET estimated_hours = 60, complexity_score = 4 WHERE title = 'Wireframes';
UPDATE project_tasks SET estimated_hours = 90, complexity_score = 7 WHERE title = 'API Integration';

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;

COMMIT;