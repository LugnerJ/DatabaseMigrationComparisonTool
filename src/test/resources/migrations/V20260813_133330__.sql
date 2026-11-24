DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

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
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    owner_id INTEGER REFERENCES employees(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(500),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 200000.00);

INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Alice', 'Smith', 1, 'alice.smith@corp.com', 95000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Bob', 'Johnson', 1, 'bob.johnson@corp.com', 85000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Charlie', 'Davis', 2, 'charlie.davis@corp.com', 65000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Diana', 'Evans', 3, 'diana.evans@corp.com', 70000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Edward', 'Wilson', 4, 'edward.wilson@corp.com', 75000);

INSERT INTO projects (title, owner_id, priority) VALUES ('Cloud Migration', 1, 1);
INSERT INTO projects (title, owner_id, priority) VALUES ('HR Portal Redesign', 3, 2);
INSERT INTO projects (title, owner_id, priority) VALUES ('Q4 Marketing Campaign', 4, 3);
INSERT INTO projects (title, owner_id, priority) VALUES ('Sales Optimization', 5, 2);
INSERT INTO projects (title, owner_id, priority) VALUES ('Server Maintenance', 2, 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 1, 'Define API Architecture', 'Completed', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 2, 'Setup Kubernetes Cluster', 'In Progress', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (2, 3, 'User Requirements Gathering', 'Pending', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (3, 4, 'Draft Ad Copy', 'In Progress', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (4, 5, 'Update CRM Pipeline', 'Pending', 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (5, 2, 'Security Patching', 'Pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 1, 'Integrate Authentication', 'Pending', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (2, 3, 'Backend API Design', 'Pending', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (3, 4, 'Social Media Setup', 'Pending', 25);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (4, 5, 'Data Export Cleanup', 'Pending', 20);

ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE priority = 1;
UPDATE project_tasks SET status = 'Completed' WHERE status = 'Pending' AND estimated_hours < 20;

INSERT INTO departments (name, budget) VALUES ('Legal', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 180000.00);
INSERT INTO departments (name, budget) VALUES ('IT Support', 90000.00);
INSERT INTO departments (name, budget) VALUES ('R&D', 400000.00);
INSERT INTO departments (name, budget) VALUES ('Customer Success', 120000.00);

INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Fiona', 'Miller', 6, 'fiona.miller@corp.com', 90000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('George', 'Wilson', 7, 'george.wilson@corp.com', 95000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Hannah', 'Taylor', 8, 'hannah.taylor@corp.com', 60000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Ian', 'Anderson', 9, 'ian.anderson@corp.com', 110000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Julia', 'Thomas', 10, 'julia.thomas@corp.com', 70000);

UPDATE projects SET description = 'Migration of legacy services to cloud infrastructure.' WHERE id = 1;
UPDATE projects SET description = 'Revamp the internal HR management portal.' WHERE id = 2;
UPDATE projects SET description = 'Coordinate social media and email marketing efforts.' WHERE id = 3;
UPDATE projects SET description = 'Improve CRM data quality and sales process efficiency.' WHERE id = 4;
UPDATE projects SET description = 'Perform necessary security updates.' WHERE id = 5;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18,2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20,2);
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) SELECT 1, id, 'Audit Legacy Logs', 'Pending', 15 FROM employees WHERE department_id = 1;
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) SELECT 2, id, 'Legal Review', 'Pending', 10 FROM employees WHERE department_id = 6;
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) SELECT 4, id, 'Financial Reporting', 'Pending', 25 FROM employees WHERE department_id = 7;

UPDATE employees SET is_active = FALSE WHERE id = 5;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';

DELETE FROM project_tasks WHERE estimated_hours > 100;
DELETE FROM employees WHERE email IS NULL;
DELETE FROM departments WHERE id = 100;

ALTER TABLE projects RENAME COLUMN priority TO importance_score;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO surname;

INSERT INTO departments (name, budget) VALUES ('Temporary Unit', 0.00);
UPDATE departments SET name = 'Special Projects' WHERE name = 'Temporary Unit';
DELETE FROM departments WHERE name = 'Special Projects';

SELECT * FROM staff_members;
SELECT * FROM projects;
SELECT * FROM project_tasks;