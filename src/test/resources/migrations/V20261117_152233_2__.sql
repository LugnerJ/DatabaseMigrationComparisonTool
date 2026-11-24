DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    head_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'open'
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES employees(employee_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 82000.00);
INSERT INTO departments (department_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (department_name, location) VALUES ('Product', 'Building B');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Frontend Revamp', 30000.00, 'planned');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Database Schema Design', 'in-progress', 5);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'API Implementation', 'open', 4);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Adding index suggestions');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Frontend Developer');
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000.00;
UPDATE tasks SET status = 'completed' WHERE due_date < CURRENT_DATE AND status != 'completed';
DELETE FROM task_comments WHERE is_flagged = TRUE;
INSERT INTO task_history (task_id, changed_by, old_status, new_status) SELECT task_id, 1, 'open', 'in-progress' FROM tasks WHERE task_id = 1;
INSERT INTO task_history (task_id, changed_by, old_status, new_status) SELECT task_id, 2, 'in-progress', 'completed' FROM tasks WHERE task_id = 1;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT * FROM tasks WHERE status = 'open';
SELECT * FROM projects p JOIN departments d ON p.manager_id = d.head_employee_id;
SELECT e.first_name, e.last_name, p.project_name FROM employees e JOIN project_assignments pa ON e.employee_id = pa.employee_id JOIN projects p ON pa.project_id = p.project_id;
SELECT avg(salary) FROM employees;
SELECT sum(budget) FROM projects WHERE status = 'in-progress';
SELECT max(priority) FROM tasks;
SELECT min(due_date) FROM tasks;
SELECT upper(first_name), lower(email) FROM employees;
SELECT project_name, length(project_name) FROM projects;
SELECT COALESCE(description, 'No description provided') FROM tasks;
SELECT CASE WHEN salary > 80000 THEN 'High' ELSE 'Standard' END AS salary_grade FROM employees;
SELECT CURRENT_USER;
SELECT CURRENT_DATE;
SELECT now();
SELECT * FROM employees ORDER BY last_name ASC;
SELECT * FROM projects ORDER BY budget DESC;
SELECT * FROM tasks LIMIT 10 OFFSET 0;
SELECT DISTINCT status FROM tasks;
SELECT * FROM employees WHERE first_name LIKE 'J%';
SELECT * FROM projects WHERE budget BETWEEN 20000 AND 60000;
SELECT * FROM tasks WHERE status IN ('open', 'in-progress');
SELECT * FROM employees WHERE department_id IS NOT NULL;
SELECT * FROM employees WHERE department_id IS NULL;
SELECT * FROM tasks WHERE description IS NULL;
SELECT * FROM tasks WHERE description IS NOT NULL;
SELECT * FROM employees e1, employees e2 WHERE e1.employee_id <> e2.employee_id AND e1.salary = e2.salary;
SELECT * FROM projects p1 LEFT JOIN projects p2 ON p1.project_id = p2.project_id;
SELECT * FROM projects p1 RIGHT JOIN projects p2 ON p1.project_id = p2.project_id;
SELECT * FROM projects p1 FULL OUTER JOIN projects p2 ON p1.project_id = p2.project_id;
SELECT * FROM tasks CROSS JOIN projects;
SELECT * FROM employees WHERE employee_id IN (SELECT employee_id FROM project_assignments);
SELECT * FROM employees WHERE EXISTS (SELECT 1 FROM project_assignments WHERE project_assignments.employee_id = employees.employee_id);
SELECT * FROM employees WHERE NOT EXISTS (SELECT 1 FROM project_assignments WHERE project_assignments.employee_id = employees.employee_id);
SELECT assigned_to, sum(actual_hours) FROM tasks GROUP BY assigned_to;
SELECT project_id, count(*) FROM tasks GROUP BY project_id HAVING count(*) > 1;
SELECT * FROM (SELECT * FROM employees) AS emp_sub;
SELECT * FROM tasks WHERE task_id = ANY (SELECT task_id FROM task_history);
SELECT * FROM tasks WHERE task_id = SOME (SELECT task_id FROM task_history);
SELECT * FROM projects WHERE project_id = (SELECT max(project_id) FROM projects);
SELECT * FROM employees WHERE salary > (SELECT avg(salary) FROM employees);
SELECT * FROM employees WHERE (first_name, last_name) = ('John', 'Doe');
SELECT * FROM tasks WHERE (project_id, status) IN (SELECT project_id, status FROM tasks WHERE priority = 5);
SELECT * FROM employees e1 WHERE salary > (SELECT avg(salary) FROM employees e2 WHERE e1.department_id = e2.department_id);
SELECT * FROM projects LIMIT 1;
SELECT * FROM tasks LIMIT 1;
SELECT * FROM employees LIMIT 1;
SELECT * FROM departments LIMIT 1;
SELECT * FROM task_history LIMIT 1;
SELECT * FROM task_comments LIMIT 1;
SELECT * FROM project_assignments LIMIT 1;