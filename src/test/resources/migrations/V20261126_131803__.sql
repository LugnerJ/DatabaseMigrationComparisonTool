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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    priority INTEGER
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

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 88000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 2, 75000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'White', 'bob.white@corp.com', '2022-07-19', 3, 72000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', '2023-01-10', 4, 65000, 'HR Coordinator');

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Q4 Sales Drive', '2023-10-01', '2023-12-31', 2, 'Planned');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Brand Refresh', '2023-05-01', '2023-09-30', 3, 'Completed');

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, priority) VALUES (1, 'AWS Setup', 'Setup VPC and EC2', 1, '2023-02-01 17:00:00', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, priority) VALUES (1, 'Database Migration', 'Migrate data to RDS', 2, '2023-03-01 17:00:00', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, priority) VALUES (2, 'Lead Generation', 'Contact list outreach', 3, '2023-11-01 17:00:00', 2);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, priority) VALUES (3, 'Logo Update', 'Redesign brand identity', 4, '2023-08-15 17:00:00', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;

UPDATE departments SET location = 'New York' WHERE id = 1;
UPDATE departments SET location = 'San Francisco' WHERE id = 2;
UPDATE departments SET location = 'Chicago' WHERE id = 3;
UPDATE departments SET location = 'Boston' WHERE id = 4;
UPDATE departments SET location = 'Austin' WHERE id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 3 WHERE id = 2;
UPDATE projects SET manager_id = 4 WHERE id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 120 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 60 WHERE id = 4;

UPDATE employees SET emergency_contact = 'Spouse' WHERE id = 1;
UPDATE employees SET emergency_contact = 'Parent' WHERE id = 2;
UPDATE employees SET emergency_contact = 'Friend' WHERE id = 3;
UPDATE employees SET emergency_contact = 'Spouse' WHERE id = 4;
UPDATE employees SET emergency_contact = 'Parent' WHERE id = 5;

UPDATE projects SET priority_level = 2 WHERE id = 1;
UPDATE projects SET priority_level = 3 WHERE id = 2;
UPDATE projects SET priority_level = 1 WHERE id = 3;

UPDATE project_tasks SET completion_percentage = 90 WHERE id = 1;
UPDATE project_tasks SET completion_percentage = 50 WHERE id = 2;
UPDATE project_tasks SET completion_percentage = 10 WHERE id = 3;
UPDATE project_tasks SET completion_percentage = 100 WHERE id = 4;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);