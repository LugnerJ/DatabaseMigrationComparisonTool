DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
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
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2023-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2023-02-20');

INSERT INTO projects (name, description, start_date, status) VALUES ('Cloud Migration', 'Migrating legacy servers to cloud', '2024-01-01', 'active');
INSERT INTO projects (name, description, start_date, status) VALUES ('Brand Refresh', 'New logo and identity', '2024-03-01', 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Inventory Hardware', 1, '2024-02-01', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Setup VPC', 2, '2024-02-15', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Data Migration', 1, '2024-03-01', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101', office_location = 'Building A' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_location = 'Building B' WHERE id = 2;
UPDATE projects SET manager_id = 1 WHERE id = 1;

INSERT INTO departments (name, budget, parent_department_id) VALUES ('DevOps', 100000.00, 1);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, phone_number, office_location) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, '2023-06-01', '555-0103', 'Building A');
INSERT INTO projects (name, description, start_date, status, manager_id) VALUES ('Security Audit', 'Reviewing system security', '2024-05-01', 'planned', 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Security Analyst');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, is_completed) VALUES (2, 'Initial Assessment', 3, '2024-06-01', 1, FALSE);

ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50) DEFAULT 'Full-time';

UPDATE departments SET head_of_department_id = 1 WHERE id = 1;
UPDATE departments SET head_of_department_id = 3 WHERE id = 3;
UPDATE project_members SET hours_allocated = 40 WHERE project_id = 1 AND employee_id = 1;
UPDATE project_members SET hours_allocated = 20 WHERE project_id = 1 AND employee_id = 2;
UPDATE project_tasks SET notes = 'Focus on main data center' WHERE id = 1;
UPDATE employees SET employment_type = 'Contractor' WHERE id = 3;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, is_completed, notes) VALUES (2, 'System Penetration Test', 3, '2024-07-01', 2, FALSE, 'Requires external access');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, is_completed, notes) VALUES (2, 'Reporting', 3, '2024-07-15', 1, FALSE, 'Final sign-off required');
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (2, 1, 'Supervisor', 5);
INSERT INTO departments (name, budget, parent_department_id, head_of_department_id) VALUES ('Infrastructure', 300000.00, 1, 2);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, phone_number, office_location, employment_type) VALUES ('Bob', 'White', 'bob.white@corp.com', 4, '2024-01-10', '555-0104', 'Building B', 'Full-time');