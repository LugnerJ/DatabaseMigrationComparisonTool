DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Brown', 'abrown@corp.com', '2019-06-10', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'White', 'bwhite@corp.com', '2022-09-01', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Green', 'cgreen@corp.com', '2023-01-15', 4);

INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', 1, 'active');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('HR Portal Update', '2024-02-01', 3, 'planning');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Sales Campaign', '2024-03-01', 4, 'active');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Marketing Refresh', '2024-04-01', 5, 'active');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Audit Compliance', '2024-05-01', 2, 'planning');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Setup AWS', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Migrate DB', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Review Policies', 1, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (3, 'Campaign Creative', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (4, 'Social Media Blast', 3, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;

UPDATE employees SET middle_name = 'Middle' WHERE id > 0;
UPDATE departments SET description = 'Main Dept' WHERE id > 0;
UPDATE projects SET cost_center = 'CC-001' WHERE id > 0;
UPDATE project_tasks SET estimated_hours = 40 WHERE id > 0;
UPDATE project_tasks SET completion_percentage = 0 WHERE id > 0;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'GEN';
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;

ALTER TABLE employees RENAME COLUMN middle_name TO m_name;
ALTER TABLE departments RENAME COLUMN description TO desc_text;
ALTER TABLE projects RENAME COLUMN category TO cat_name;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO est_h;
ALTER TABLE project_tasks RENAME COLUMN actual_hours TO act_h;

ALTER TABLE employees RENAME COLUMN m_name TO middle_name;
ALTER TABLE departments RENAME COLUMN desc_text TO description;
ALTER TABLE projects RENAME COLUMN cat_name TO category;
ALTER TABLE project_tasks RENAME COLUMN est_h TO estimated_hours;
ALTER TABLE project_tasks RENAME COLUMN act_h TO actual_hours;

INSERT INTO departments (name, location, budget, description, internal_code) VALUES ('Operations', 'Building F', 400000.00, 'Core Operations', 'OPS-01');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, phone_number, address) VALUES ('Dave', 'Black', 'dblack@corp.com', '2023-05-20', 6, '555-0101', 'Street 1');
INSERT INTO projects (title, start_date, manager_id, status, cost_center, category) VALUES ('Inventory Cleanup', '2024-06-01', 6, 'active', 'CC-002', 'Operations');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours, actual_hours, completion_percentage) VALUES (6, 'Audit Stock', 1, 6, 20, 5, 25);