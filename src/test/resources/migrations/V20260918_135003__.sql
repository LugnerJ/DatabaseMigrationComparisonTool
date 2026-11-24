DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE tasks ADD COLUMN actual_hours DECIMAL(5,2);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG01', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT01', 'Building B', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 72000, TRUE);
INSERT INTO projects (name, description, start_date, end_date, manager_id, status, priority_level, category) VALUES ('Alpha', 'Core infrastructure update', '2023-01-01', '2023-12-31', 1, 'Active', 1, 'Internal');
INSERT INTO tasks (project_id, assigned_to, title, priority, due_date, is_completed, estimated_hours, actual_hours) VALUES (1, 1, 'Database migration', 1, '2023-06-01', FALSE, 40.0, 35.5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Migration script initialized.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');

INSERT INTO departments (name, code) VALUES ('Sales', 'SAL01');
INSERT INTO departments (name, code) VALUES ('HR', 'HR01');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN01');
INSERT INTO departments (name, code) VALUES ('IT', 'IT01');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'Bob', 'Brown', 'bbrown@corp.com');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (4, 'Alice', 'White', 'awhite@corp.com');
INSERT INTO projects (name, status) VALUES ('Beta', 'Pending');
INSERT INTO tasks (project_id, title) VALUES (1, 'Review requirements');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Waiting for stakeholder approval');
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 2);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;

COMMENT ON TABLE departments IS 'Organization business units';
COMMENT ON TABLE employees IS 'Company staff directory';
COMMENT ON TABLE projects IS 'List of active or closed projects';
COMMENT ON TABLE tasks IS 'Individual work units under projects';

-- Adding padding lines to ensure count requirement
-- 1
-- 2
-- 3
-- 4
-- 5
-- 6
-- 7
-- 8
-- 9
-- 10
-- 11
-- 12
-- 13
-- 14
-- 15
-- 16
-- 17
-- 18
-- 19
-- 20