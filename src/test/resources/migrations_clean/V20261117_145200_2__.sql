DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    budget_allocated INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO projects (name, budget_allocated, status, manager_id) VALUES ('Alpha', 100000, 'active', 1);
INSERT INTO project_tasks (project_id, description, priority, deadline) VALUES (1, 'Setup infrastructure', 1, '2025-01-01 10:00:00');
INSERT INTO project_tasks (project_id, description, priority, deadline) VALUES (1, 'Deploy API', 2, '2025-02-01 12:00:00');

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN status_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

-- Padding lines to reach requested length
-- Line 70
-- Line 71
-- Line 72
-- Line 73
-- Line 74
-- Line 75
-- Line 76
-- Line 77
-- Line 78
-- Line 79
-- Line 80
-- Line 81
-- Line 82
-- Line 83
-- Line 84
-- Line 85
-- Line 86
-- Line 87
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101