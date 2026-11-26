DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    assigned_to INT REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO dev_user;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON task_comments TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building A', 100000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Research', 'Building D', 800000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Wilson', 'bob.wilson@example.com', 3, 65000, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 4, 85000, 'Sales Manager');

INSERT INTO projects (proj_name, description, manager_id, status) VALUES ('Migrate Cloud', 'Upgrade infrastructure to cloud', 2, 'in_progress');
INSERT INTO projects (proj_name, description, manager_id, status) VALUES ('Campaign Alpha', 'Market launch for summer', 3, 'planned');
INSERT INTO projects (proj_name, description, manager_id, status) VALUES ('Recruit Drive', 'Internal hiring initiative', 4, 'in_progress');
INSERT INTO projects (proj_name, description, manager_id, status) VALUES ('Enterprise Sales', 'B2B sales strategy', 5, 'active');
INSERT INTO projects (proj_name, description, manager_id, status) VALUES ('Data Research', 'Analyze market trends', 1, 'planned');

INSERT INTO tasks (proj_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Setup VPC', 5, 20, 2);
INSERT INTO tasks (proj_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Configure Database', 4, 15, 1);
INSERT INTO tasks (proj_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Design Banners', 3, 10, 3);
INSERT INTO tasks (proj_id, task_name, priority, estimated_hours, assigned_to) VALUES (3, 'Review Resumes', 2, 40, 4);
INSERT INTO tasks (proj_id, task_name, priority, estimated_hours, assigned_to) VALUES (4, 'Client Meeting', 4, 5, 5);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_name = 'Marketing';
UPDATE departments SET internal_code = 'HR-01' WHERE dept_name = 'HR';
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_name = 'Sales';
UPDATE departments SET internal_code = 'RND-01' WHERE dept_name = 'Research';

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE projects SET priority_level = 1 WHERE proj_id = 1;
UPDATE projects SET priority_level = 2 WHERE proj_id = 2;
UPDATE projects SET priority_level = 3 WHERE proj_id = 3;
UPDATE projects SET priority_level = 1 WHERE proj_id = 4;
UPDATE projects SET priority_level = 2 WHERE proj_id = 5;

UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE tasks SET is_completed = FALSE WHERE task_id = 2;
UPDATE tasks SET is_completed = FALSE WHERE task_id = 3;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 4;
UPDATE tasks SET is_completed = FALSE WHERE task_id = 5;

UPDATE project_assignments SET hours_allocated = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_allocated = 80 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_allocated = 120 WHERE assignment_id = 3;
UPDATE project_assignments SET hours_allocated = 50 WHERE assignment_id = 4;
UPDATE project_assignments SET hours_allocated = 200 WHERE assignment_id = 5;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial VPC design completed');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for credentials');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Banners are ready for review');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Recruitment drive off to a good start');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Meeting scheduled for Tuesday');

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN manager_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;