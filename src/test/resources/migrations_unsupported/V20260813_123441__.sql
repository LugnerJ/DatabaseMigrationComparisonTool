DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned',
    deadline DATE,
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Research', 250000.00, 'Boston');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2022-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, '2022-03-22');

INSERT INTO projects (title, manager_id, status, deadline, description) VALUES ('Cloud Migration', 1, 'active', '2024-12-31', 'Migrating legacy infrastructure to cloud');
INSERT INTO projects (title, manager_id, status, deadline, description) VALUES ('AI Research', 2, 'active', '2025-06-30', 'Development of proprietary LLM');

INSERT INTO project_tasks (project_id, title, assigned_to, priority, completed) VALUES (1, 'Setup VPC', 1, 1, TRUE);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, completed) VALUES (1, 'Data Backup', 2, 2, FALSE);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, completed) VALUES (2, 'Model Training', 2, 1, FALSE);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;

COMMENT ON TABLE departments IS 'Organizational divisions within the enterprise';
COMMENT ON TABLE employees IS 'Human resources registry';
COMMENT ON TABLE projects IS 'Active and backlog initiatives';
COMMENT ON COLUMN employees.salary IS 'Annual base compensation';
COMMENT ON COLUMN projects.cost_estimate IS 'Projected total spend';

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation_type) VALUES ('departments', 'INSERT');
INSERT INTO audit_log (table_name, operation_type) VALUES ('employees', 'INSERT');

CREATE TABLE office_assets (
    id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    purchase_price INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(id)
);

CREATE TABLE system_settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_settings (key, value) VALUES ('app_version', '1.0.0');
INSERT INTO system_settings (key, value) VALUES ('db_mode', 'production');

ALTER TABLE office_assets ADD COLUMN status VARCHAR(20);
ALTER TABLE office_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE deadline < CURRENT_DATE;
DELETE FROM audit_log WHERE changed_at < '2023-01-01';