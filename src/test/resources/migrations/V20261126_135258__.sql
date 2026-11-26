DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    start_date DATE,
    end_date DATE,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    change_summary TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);

INSERT INTO projects (manager_id, title, status, start_date, description) VALUES (1, 'Database Migration', 'active', '2023-10-01', 'Migrating legacy system to Postgres 16');
INSERT INTO projects (manager_id, title, status, start_date, description) VALUES (2, 'Marketing Campaign', 'planned', '2023-11-01', 'Q4 brand awareness campaign');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 3, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Import', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Social Media Ads', 1, 15);

INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 3);

INSERT INTO project_logs (project_id, change_summary) VALUES (1, 'Initialized project');
INSERT INTO project_logs (project_id, change_summary) VALUES (1, 'Updated requirements');
INSERT INTO project_logs (project_id, change_summary) VALUES (2, 'Initial planning phase');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SAL-001' WHERE name = 'Sales';

SELECT * FROM employees WHERE salary > 80000;
SELECT d.name, count(e.id) FROM departments d LEFT JOIN employees e ON d.id = e.department_id GROUP BY d.name;
SELECT p.title, t.title FROM projects p JOIN tasks t ON p.id = t.project_id;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_logs_proj ON project_logs(project_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO read_only_user;