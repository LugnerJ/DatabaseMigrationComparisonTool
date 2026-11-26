DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    head_count INTEGER DEFAULT 0
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    employment_type VARCHAR(20) DEFAULT 'full-time'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER DEFAULT 1,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('HR', 'HR', 'Building B');

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Admin', 'alice@company.com', 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Dev', 'bob@company.com', 'Developer');

INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Migration Alpha', '2023-01-01', 1, 'In Progress');

INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (1, 'Database Design', 2, '2023-12-31');

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Lead Dev');

ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employees RENAME COLUMN job_title TO current_title;
ALTER TABLE projects RENAME COLUMN description TO project_summary;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_assignments RENAME COLUMN role_name TO assignment_role;

COMMENT ON TABLE departments IS 'Stores organizational units';
COMMENT ON TABLE employees IS 'Stores company personnel data';
COMMENT ON TABLE projects IS 'Tracks current business initiatives';
COMMENT ON TABLE tasks IS 'Individual work items for projects';
COMMENT ON TABLE project_assignments IS 'Links employees to specific projects';

INSERT INTO departments (department_name, code, office_location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, current_title) VALUES (2, 'Charlie', 'User', 'charlie@company.com', 'HR Lead');
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Branding Update', '2023-06-01', 1, 'Planned');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (2, 'Market Analysis', 1, '2024-01-15');
INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (1, 2, 'Coordinator');

UPDATE departments SET office_location = 'Building Z' WHERE code = 'ENG';
UPDATE employees SET salary = 90000 WHERE email = 'alice@company.com';
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET is_completed = TRUE WHERE id = 1;
UPDATE project_assignments SET hours_allocated = 40 WHERE id = 1;

INSERT INTO departments (department_name, code, office_location) VALUES ('Sales', 'SLS', 'Building D');
INSERT INTO employees (department_id, first_name, last_name, email, current_title) VALUES (3, 'Diana', 'Sales', 'diana@company.com', 'Account Manager');
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Sales Campaign', '2023-07-01', 3, 'Active');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (3, 'Prepare Leads', 3, '2024-02-01');
INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (3, 3, 'Sales Lead');

UPDATE departments SET budget_limit = 500000 WHERE department_name = 'Engineering';
UPDATE departments SET budget_limit = 200000 WHERE department_name = 'Marketing';
UPDATE departments SET budget_limit = 150000 WHERE department_name = 'Sales';

ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_update TEXT;

COMMIT;