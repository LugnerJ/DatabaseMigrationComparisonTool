DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 750000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-03-22', 72000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 1, '2021-06-10', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, '2018-11-05', 65000);
INSERT INTO projects (title, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'active');
INSERT INTO projects (title, start_date, status) VALUES ('AI Research', '2023-05-01', 'planned');
INSERT INTO projects (title, start_date, status) VALUES ('Office Expansion', '2023-09-01', 'planned');
INSERT INTO tasks (project_id, assigned_to, description, priority) VALUES (1, 1, 'Setup Kubernetes Cluster', 1);
INSERT INTO tasks (project_id, assigned_to, description, priority) VALUES (1, 3, 'Configure Load Balancers', 2);
INSERT INTO tasks (project_id, assigned_to, description, priority) VALUES (2, 3, 'Model Training', 1);
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Started setup process.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 3, 'Looks good so far.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 3, 'Waiting for network access.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 3, 'DevOps Specialist');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Lead Researcher');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN description_text TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 1 AND end_date IS NOT NULL;
DELETE FROM task_comments WHERE content LIKE '%delete%';
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Updated task status to in-progress.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 3, 'Dependency conflict found.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (3, 3, 'Reviewing research papers.');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, '2022-02-14', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana.e@corp.com', 5, '2022-08-20', 88000);
INSERT INTO tasks (project_id, assigned_to, description, priority) VALUES (3, 4, 'Office layout design', 3);
INSERT INTO tasks (project_id, assigned_to, description, priority) VALUES (2, 5, 'Review training data', 2);
INSERT INTO projects (title, start_date, status) VALUES ('Annual Audit', '2023-12-01', 'planned');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 4, 'Audit Manager');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (4, 4, 'Starting initial audit phase.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (5, 5, 'Dataset clean and ready.');
UPDATE projects SET description_text = 'High priority AI model training.' WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 100 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 60 WHERE task_id = 5;
UPDATE employees SET middle_name = 'James' WHERE employee_id = 1;
UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 2;
UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 3;
UPDATE employees SET middle_name = 'Edward' WHERE employee_id = 4;
UPDATE employees SET middle_name = 'Rose' WHERE employee_id = 5;
UPDATE employees SET middle_name = 'Frank' WHERE employee_id = 6;
UPDATE employees SET middle_name = 'Grace' WHERE employee_id = 7;
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (4, 4, 'Audit preliminary meeting held.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (5, 5, 'Found minor errors in input files.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 2, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 1, 'Consultant');
UPDATE projects SET description_text = 'Migration to cloud infrastructure.' WHERE project_id = 1;
UPDATE projects SET description_text = 'Office renovation and redesign.' WHERE project_id = 3;
UPDATE projects SET description_text = 'Annual financial audit process.' WHERE project_id = 4;
COMMIT;