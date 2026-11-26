DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1, 80000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-10-20', 2, 70000);

INSERT INTO projects (title, description, department_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 1);
INSERT INTO projects (title, description, department_id) VALUES ('New Website', 'Redesign customer portal', 3);

INSERT INTO project_tasks (project_id, title, details, completed) VALUES (1, 'Database Setup', 'Initialize RDS instances', FALSE);
INSERT INTO project_tasks (project_id, title, details, completed) VALUES (1, 'App Refactoring', 'Update legacy codebase', FALSE);
INSERT INTO project_tasks (project_id, title, details, completed) VALUES (2, 'Logo Design', 'Create vector assets', TRUE);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Project Coordinator');

INSERT INTO departments (name, location, budget) SELECT name || ' - Expansion', location || ' Annex', budget * 1.5 FROM departments WHERE is_active = TRUE;
UPDATE employees SET salary = salary * 1.1 WHERE department_id = 1;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_id = 1;

INSERT INTO project_tasks (project_id, title, details) SELECT project_id, 'Audit ' || title, 'Review all components' FROM projects;

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) 
VALUES ('Test', 'User', 'test@corp.com', CURRENT_DATE, 1, 50000);

UPDATE employees SET status = 'active' WHERE salary > 75000;
UPDATE employees SET status = 'part-time' WHERE salary <= 75000;

INSERT INTO projects (title, description) VALUES ('Infrastructure Cleanup', 'Remove unused resources');
INSERT INTO project_tasks (project_id, title) SELECT project_id, 'Identify ' || title FROM projects WHERE description IS NOT NULL;

INSERT INTO project_members (project_id, employee_id, role) SELECT 2, employee_id, 'Contributor' FROM employees WHERE department_id = 1;

UPDATE departments SET budget = budget + 5000 WHERE name LIKE '%Engineering%';

INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Security Review', 'Conduct penetration test');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Documentation', 'Write technical documentation');
INSERT INTO project_tasks (project_id, title, details) VALUES (2, 'Social Media Campaign', 'Plan Q4 strategy');

UPDATE employees SET status = 'senior' WHERE hire_date < '2020-01-01';
UPDATE employees SET status = 'junior' WHERE hire_date >= '2020-01-01' AND status IS NULL;

INSERT INTO project_members (project_id, employee_id, role) SELECT 1, 3, 'Support';

UPDATE departments SET is_active = FALSE WHERE budget < 150000;

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Budget Review');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Vendor Negotiation');

UPDATE projects SET priority = 2 WHERE title LIKE '%Migration%';

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'White', 'bob@corp.com', '2023-01-01', 3, 60000);

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Intern');

UPDATE employees SET salary = salary + 1000 WHERE status = 'senior';

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup');

UPDATE projects SET description = 'Final review phase' WHERE project_id = 2;

UPDATE departments SET location = 'Building D' WHERE name = 'Marketing';

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Documentation Update');

UPDATE employees SET salary = salary + 500 WHERE salary < 60000;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 4, 'Support');

UPDATE projects SET priority = 3 WHERE title = 'New Website';

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Final Report');

UPDATE departments SET budget = budget + 10000 WHERE name = 'HR';

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

UPDATE employees SET status = 'Lead' WHERE last_name = 'Doe';

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Meeting');

UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '60 days' WHERE priority = 1;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Manager');

UPDATE employees SET salary = salary + 200 WHERE department_id = 2;

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Refactoring');

UPDATE projects SET priority = 5 WHERE title = 'Infrastructure Cleanup';

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Consultant');

UPDATE departments SET budget = budget - 1000 WHERE name = 'HR';

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Testing');

UPDATE employees SET status = 'Consultant' WHERE employee_id = 3;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Consultant');

UPDATE projects SET description = 'Archived' WHERE title = 'Infrastructure Cleanup';

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Report submission');

UPDATE departments SET is_active = TRUE WHERE location = 'Building D';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead');

UPDATE employees SET salary = salary + 100 WHERE department_id = 3;

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Data Entry');

UPDATE projects SET priority = 1 WHERE priority = 5;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Support');

UPDATE departments SET budget = budget + 500 WHERE name = 'Marketing';

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Validation');

UPDATE employees SET status = 'Manager' WHERE last_name = 'Smith';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Contributor');

UPDATE projects SET end_date = NULL WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Handover');

UPDATE departments SET name = 'Corporate Marketing' WHERE name = 'Marketing';

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Lead');

UPDATE employees SET salary = salary + 50 WHERE salary > 80000;

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Finalization');

UPDATE projects SET priority = 2 WHERE title = 'Cloud Migration';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 4, 'Consultant');

UPDATE departments SET location = 'Building E' WHERE location = 'Building D';

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Review');

UPDATE employees SET status = 'Permanent' WHERE status IS NULL;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Manager');

UPDATE projects SET description = 'Active' WHERE description = 'Archived';

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Post-mortem');

UPDATE departments SET budget = budget + 100 WHERE name = 'Corporate Marketing';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Manager');

UPDATE employees SET salary = salary + 10 WHERE salary < 90000;

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Clean up');

UPDATE projects SET priority = 1 WHERE priority = 2;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Contributor');

UPDATE departments SET name = 'Corporate HR' WHERE name = 'HR';

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Feedback');

UPDATE employees SET status = 'Temporary' WHERE first_name = 'Test';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Lead');

UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '100 days' WHERE title = 'New Website';

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Wrap up');

UPDATE departments SET budget = budget + 10 WHERE name = 'Corporate HR';

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Consultant');

UPDATE employees SET salary = salary + 5 WHERE salary > 50000;

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Sign-off')