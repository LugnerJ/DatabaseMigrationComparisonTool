DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    address VARCHAR(500),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT, INSERT ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT analyst_role TO intern_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 200000.00);
INSERT INTO employees (username, email, department_id, hire_date) VALUES ('jdoe', 'jdoe@corp.com', 1, '2023-01-10');
INSERT INTO employees (username, email, department_id, hire_date) VALUES ('asmith', 'asmith@corp.com', 2, '2023-02-15');
INSERT INTO employees (username, email, department_id, hire_date) VALUES ('rblack', 'rblack@corp.com', 1, '2023-03-01');
INSERT INTO employees (username, email, department_id, hire_date) VALUES ('mwhite', 'mwhite@corp.com', 4, '2023-03-10');
INSERT INTO employees (username, email, department_id, hire_date) VALUES ('kgreen', 'kgreen@corp.com', 5, '2023-04-05');
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Alpha', '2024-01-01', '2024-06-01', 'InProgress', 1);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Beta', '2024-02-01', '2024-07-01', 'Planned', 2);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Gamma', '2024-03-01', '2024-08-01', 'InProgress', 1);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Delta', '2024-04-01', '2024-09-01', 'Planned', 3);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Epsilon', '2024-05-01', '2024-10-01', 'Draft', 4);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (1, 'Setup DB', 'Initialize Postgres', 1, '2024-01-15 12:00:00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (1, 'Write API', 'REST endpoints', 3, '2024-02-01 12:00:00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (2, 'Market Analysis', 'Research trends', 2, '2024-02-15 12:00:00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (3, 'UI Design', 'Sketching', 1, '2024-03-15 12:00:00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (4, 'Logistics', 'Supply chain', 4, '2024-04-15 12:00:00');
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN rank_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (1, '123 Maple St', '555-0101', 'Dev Lead');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (2, '456 Oak Ave', '555-0102', 'Marketing Specialist');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (3, '789 Pine Ln', '555-0103', 'Junior Dev');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (4, '321 Elm Rd', '555-0104', 'Operations Mgr');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (5, '654 Birch Dr', '555-0105', 'Sales Exec');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 1, 'Support');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 2, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 4, 'Consultant');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (5, 5, 'Owner');
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_user ON project_tasks(assigned_to);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_emp_username ON employees(username);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_proj_priority ON projects(priority);
CREATE INDEX idx_emp_active ON employees(is_active);
CREATE INDEX idx_dept_loc ON departments(location);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN allocation_pct INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME TO employees;
ALTER TABLE project_tasks RENAME COLUMN description TO task_notes;
ALTER TABLE project_tasks RENAME COLUMN task_name TO title;
ALTER TABLE project_tasks RENAME COLUMN due_date TO target_date;
ALTER TABLE projects RENAME COLUMN priority TO importance;
ALTER TABLE projects RENAME COLUMN status TO state;