DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    description TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER DEFAULT 3,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON department_assignments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Smith', 'alice@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'Johnson', 'bob@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Charlie', 'Davis', 'charlie@example.com');
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'active');
INSERT INTO projects (project_name, status) VALUES ('System Beta', 'planned');
INSERT INTO department_assignments (employee_id, department_id) VALUES (1, 1);
INSERT INTO department_assignments (employee_id, department_id) VALUES (2, 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Import', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Initial Setup', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_members ADD COLUMN exit_date DATE;

INSERT INTO employees (first_name, last_name, email, middle_name) VALUES ('David', 'Wilson', 'david@example.com', 'Q');
INSERT INTO employees (first_name, last_name, email, middle_name) VALUES ('Eve', 'Brown', 'eve@example.com', 'M');
INSERT INTO departments (dept_name, budget, location, contact_email) VALUES ('Sales', 300000.00, 'Building C', 'sales@example.com');
INSERT INTO projects (project_name, status, priority_rank) VALUES ('Gamma Launch', 'ongoing', 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Refactoring', 1, 40.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Testing', 2, 20.00);
INSERT INTO department_assignments (employee_id, department_id) VALUES (3, 3);
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (3, 3, 'Analyst', '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Requirement Gathering', 1, 10.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Risk Analysis', 2, 15.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Stakeholder Interview', 3, 5.00);
INSERT INTO projects (project_name, status, priority_rank) VALUES ('Delta Infrastructure', 'planned', 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Network Config', 1, 100.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Server Setup', 2, 80.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Firewall Policy', 1, 30.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Patching', 3, 20.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Security Audit', 1, 50.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Documentation', 3, 10.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Backup Test', 2, 25.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Monitoring Setup', 2, 15.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Load Balancing', 1, 35.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Caching Logic', 2, 45.00);