DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER DEFAULT 0,
    position_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    user_name VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO projects (project_name, description, start_date, budget_allocated) VALUES ('Database Migration', 'Migration to Postgres 16', '2023-10-01', 25000.00);
INSERT INTO tasks (project_id, assigned_to, title, deadline) VALUES (1, 1, 'Schema Design', '2023-11-01 17:00:00');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO audit_logs (table_name, operation, user_name, new_data) VALUES ('departments', 'INSERT', 'admin', 'name: Engineering, budget: 500000');
INSERT INTO audit_logs (table_name, operation, user_name, new_data) VALUES ('employees', 'INSERT', 'admin', 'email: john.doe@corp.com');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);

INSERT INTO departments (name, code, budget, office_location) VALUES ('Sales', 'SLS', 200000.00, 'Floor 2');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name) VALUES ('Robert', 'Brown', 'robert.b@corp.com', 2, '2019-05-10', 70000, 'Lee');
INSERT INTO projects (project_name, description, start_date, budget_allocated, progress_percentage) VALUES ('Q4 Sales Drive', 'Increase revenue', '2023-10-15', 50000.00, 10);
INSERT INTO tasks (project_id, assigned_to, title, deadline, severity_level) VALUES (2, 2, 'Draft Proposal', '2023-12-01 09:00:00', 'high');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (2, 2, 'Sales Lead');
INSERT INTO audit_logs (table_name, operation, user_name, new_data) VALUES ('projects', 'INSERT', 'admin', 'name: Q4 Sales Drive');

UPDATE employees SET salary = salary + 4250 WHERE department_id = 1;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE tasks SET is_completed = TRUE, actual_hours = 12.5 WHERE id = 1;
UPDATE departments SET budget = budget + 10000 WHERE code = 'ENG';

DELETE FROM audit_logs WHERE change_timestamp < CURRENT_DATE - INTERVAL '365 days';
INSERT INTO audit_logs (table_name, operation, user_name, new_data) VALUES ('system', 'MAINTENANCE', 'admin', 'Cleanup performed')