DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority SMALLINT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON project_tasks TO junior_developer;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, '2023-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, '2023-02-20');
INSERT INTO projects (title, description, deadline, priority, status) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2024-12-31', 1, 'Active');
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Design Architecture', 1, 40);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (1, 'Initial phase started', 1, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (1, 1, 'Lead', '2023-03-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
UPDATE employees SET middle_name = 'Ann' WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE id = 1;
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 200000.00);
INSERT INTO projects (title, description, deadline, priority, status) VALUES ('Website Redesign', 'Refresh company branding', '2024-06-01', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Draft wireframes', 2, 20);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (2, 'Waiting for assets', 2, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (2, 2, 'Developer', '2023-04-01');
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
DELETE FROM task_comments WHERE author_id IS NULL;
UPDATE projects SET status = 'Completed' WHERE deadline < CURRENT_DATE;
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, '2023-05-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 90000, '2023-06-15');
UPDATE projects SET owner_id = 1 WHERE id = 1;
UPDATE projects SET owner_id = 2 WHERE id = 2;
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (1, 'Reviewing code', 2, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (1, 'Approved', 1, CURRENT_TIMESTAMP);
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
DELETE FROM project_assignments WHERE assigned_date < '2023-01-01';
UPDATE projects SET description = 'Full redesign of UI' WHERE id = 2;
UPDATE departments SET budget = budget * 1.1 WHERE id = 1;
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, due_date) VALUES (2, 'Finalize CSS', 2, 30, '2024-05-01');
UPDATE employees SET email = 'alice.smith@newdomain.com' WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 50 WHERE id = 1;
UPDATE projects SET priority = 1 WHERE id = 2;
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (1, 2, 'QA', '2023-07-01');
UPDATE employees SET active = FALSE WHERE last_name = 'Brown';
UPDATE projects SET status = 'In Progress' WHERE id = 2;
UPDATE task_comments SET comment_text = 'Urgent update needed' WHERE id = 2;
UPDATE departments SET name = 'Engineering Dept' WHERE name = 'Engineering';
DELETE FROM task_comments WHERE comment_text = 'Pending';
UPDATE employees SET salary = 95000 WHERE id = 1;
UPDATE project_tasks SET is_completed = FALSE WHERE project_id = 2;
UPDATE projects SET deadline = '2024-07-01' WHERE id = 2;
UPDATE employees SET hire_date = '2023-01-01' WHERE id = 2;
UPDATE project_assignments SET role_name = 'Senior Lead' WHERE employee_id = 1;
UPDATE projects SET progress_percentage = 50 WHERE id = 2;
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (2, 'Checking requirements', 1, CURRENT_TIMESTAMP);
UPDATE project_tasks SET estimated_hours = 10 WHERE id = 2;
UPDATE projects SET status = 'Planning' WHERE status = 'Pending';
UPDATE employees SET first_name = 'Charles' WHERE id = 3;
UPDATE departments SET budget = 600000 WHERE name = 'Engineering Dept';
UPDATE projects SET priority = 2 WHERE status = 'Planning';
UPDATE project_tasks SET title = 'Develop Login' WHERE id = 1;
UPDATE task_comments SET author_id = 3 WHERE id = 1;
UPDATE project_assignments SET assigned_date = '2023-08-01' WHERE role_name = 'QA';
UPDATE employees SET department_id = 2 WHERE id = 1;
UPDATE projects SET owner_id = 3 WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 2;
UPDATE task_comments SET comment_text = 'Task finished successfully' WHERE id = 2;
UPDATE projects SET progress_percentage = 100 WHERE id = 2;
UPDATE employees SET salary = 65000 WHERE id = 3;
UPDATE departments SET budget = 120000 WHERE name = 'HR';
UPDATE projects SET status = 'Closed' WHERE progress_percentage = 100;
UPDATE project_tasks SET estimated_hours = 25 WHERE id = 1;
UPDATE task_comments SET comment_text = 'System verified' WHERE id = 1;
UPDATE project_assignments SET employee_id = 3 WHERE project_id = 1;
UPDATE employees SET active = TRUE WHERE id = 3;
UPDATE projects SET priority = 3 WHERE status = 'Closed';
UPDATE project_tasks SET is_completed = FALSE WHERE project_id = 1;
UPDATE task_comments SET author_id = 2 WHERE id = 2;
UPDATE departments SET name = 'Tech' WHERE name = 'Engineering Dept';
UPDATE projects SET description = 'Migration finalized' WHERE id = 1;
UPDATE employees SET email = 'diana.prince@company.com' WHERE id = 3;
UPDATE project_tasks SET title = 'Fix UI bugs' WHERE id = 2;
UPDATE project_assignments SET role_name = 'Manager' WHERE project_id = 1;
UPDATE projects SET deadline = '2024-09-01' WHERE id = 1;
UPDATE employees SET salary = salary + 1000 WHERE department_id = 2;
UPDATE departments SET budget = 350000 WHERE name = 'Sales';
UPDATE projects SET status = 'Active' WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 35 WHERE id = 2;
UPDATE task_comments SET comment_text = 'Testing phase' WHERE id = 1;
UPDATE project_assignments SET assigned_date = '2023-09-01' WHERE id = 1;
UPDATE employees SET first_name = 'Diana' WHERE id = 3;
UPDATE projects SET progress_percentage = 80 WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE task_comments SET author_id = 1 WHERE id = 1;
UPDATE departments SET budget = 150000 WHERE name = 'HR';
UPDATE projects SET priority = 1 WHERE id = 1;
UPDATE project_tasks SET title = 'Deploy Site' WHERE id = 2;
UPDATE project_assignments SET role_name = 'Lead Developer' WHERE employee_id = 2;
UPDATE employees SET salary = 80000 WHERE id = 2;
UPDATE projects SET status = 'Published' WHERE status = 'Closed';
UPDATE task_comments SET comment_text = 'Done' WHERE id = 2;
UPDATE project_tasks SET due_date = '2024-10-01' WHERE id = 2;
UPDATE projects SET description = 'Official launch' WHERE id = 2;
UPDATE departments SET name = 'Finance Dept' WHERE name = 'Finance';
UPDATE employees SET department_id = 3 WHERE id = 2;
UPDATE project_assignments SET employee_id = 2 WHERE project_id = 2;
UPDATE projects SET owner_id = 2 WHERE id = 2;
UPDATE task_comments SET author_id = 3 WHERE id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 2;
UPDATE employees SET active = TRUE WHERE id = 2;
UPDATE projects SET progress_percentage = 100 WHERE id = 2;
UPDATE departments SET budget = 250000 WHERE name = 'Finance Dept';
UPDATE projects SET priority = 2 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 45 WHERE id = 1;
UPDATE task_comments SET comment_text = 'Final review' WHERE id = 1;
UPDATE project_assignments SET role_name = 'DevOps' WHERE employee_id = 2;
UPDATE employees SET salary = 85000 WHERE id = 2;
UPDATE projects SET status = 'Finalized' WHERE id = 2;
UPDATE task_comments SET author_id = 2 WHERE id = 1;
UPDATE project_tasks SET title = 'Cleanup' WHERE id = 1;
UPDATE project_assignments SET assigned_date = '2023-10-01' WHERE id = 2;
UPDATE projects SET deadline = '2024-11-01' WHERE id = 1;
UPDATE employees SET first_name = 'Bob' WHERE id = 2;
UPDATE departments SET name = 'DevOps' WHERE name = 'Tech';
UPDATE projects SET progress_percentage = 90 WHERE id = 1;
UPDATE project_tasks SET is_completed = FALSE WHERE id = 1;
UPDATE task_comments SET comment_text = 'Working on cleanup' WHERE id = 1;
UPDATE projects SET description = 'Optimizing server' WHERE id = 1;
UPDATE employees SET email = 'bob.jones@newdomain.com' WHERE id = 2;
UPDATE projects SET owner_id = 1 WHERE id = 1;
UPDATE departments SET budget = 700000 WHERE name = 'DevOps';
UPDATE project_tasks SET estimated_hours = 60 WHERE id = 1;
UPDATE project_assignments SET role_name = 'Senior Architect' WHERE employee_id = 1;
UPDATE employees SET salary = 100000 WHERE id = 1;
UPDATE projects SET status = 'Active' WHERE id = 1;
UPDATE task_comments SET author_id = 1 WHERE id = 1;
UPDATE project_tasks SET title = 'Server Migration' WHERE id = 1;
UPDATE projects SET priority = 1 WHERE id = 1;
UPDATE employees SET active = TRUE WHERE id = 1;
UPDATE departments SET budget = 750000 WHERE name = 'DevOps';
UPDATE projects SET progress_percentage = 95 WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE task_comments SET comment_text = 'Completed' WHERE id = 1;
UPDATE project_assignments SET assigned_date = '2023-11-01' WHERE id = 1;
UPDATE projects SET deadline = '2024-12-01' WHERE id = 1;
UPDATE employees SET first_name = 'Alice' WHERE id = 1;
UPDATE projects SET status = 'Done' WHERE id = 1;
UPDATE task_comments SET author_id = 1 WHERE id = 1;
UPDATE project_tasks SET title = 'All Done' WHERE id = 1;
UPDATE projects SET description = 'Mission accomplished' WHERE id = 1;
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE departments SET budget = 800000 WHERE name = 'DevOps'