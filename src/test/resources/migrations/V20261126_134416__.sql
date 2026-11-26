DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_name VARCHAR(255),
    performed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO employee_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 2);

INSERT INTO projects (title, description, status, manager_id) VALUES ('Cloud Migration', 'Migrate on-premise to cloud', 'In Progress', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Market Research', 'Global study', 'Pending', 2);

INSERT INTO tasks (project_id, name, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 40);
INSERT INTO tasks (project_id, name, priority, estimated_hours) VALUES (1, 'Configure DB', 2, 80);
INSERT INTO tasks (project_id, name, priority, estimated_hours) VALUES (2, 'Draft Surveys', 1, 20);

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 2, 'Analyst');

INSERT INTO audit_logs (action_name, performed_by, details) VALUES ('INIT_SCHEMA', 'admin', 'Tables initialized successfully');
INSERT INTO audit_logs (action_name, performed_by, details) VALUES ('USER_CREATION', 'admin', 'Created manager and employee users');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE departments SET manager_email = 'head.eng@corp.com' WHERE department_id = 1;

INSERT INTO audit_logs (action_name, performed_by, details) VALUES ('SCHEMA_UPDATE', 'admin', 'Added columns to tables');

CREATE TABLE temp_meta (id SERIAL, key_val VARCHAR(100));
DROP TABLE temp_meta;

INSERT INTO audit_logs (action_name, performed_by, details) VALUES ('COMPLETION', 'admin', 'Full migration complete');