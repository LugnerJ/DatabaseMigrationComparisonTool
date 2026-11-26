DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', 101);
INSERT INTO departments VALUES (2, 'Design', 200000.00, 'Building B', 102);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000, 1, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 85000, 2, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 'TechCorp');
INSERT INTO projects VALUES (2, 'UI Refresh', '2023-06-01', '2024-06-01', 'Planning', 'DesignInc');

INSERT INTO project_tasks VALUES (1, 1, 'Analyze Infrastructure', 'Review current stack', 1, 101, '2023-02-01');
INSERT INTO project_tasks VALUES (2, 2, 'Wireframe Design', 'Draft initial screens', 2, 102, '2023-07-01');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect', 40);
INSERT INTO project_assignments VALUES (2, 2, 102, 'Lead Designer', 35);

INSERT INTO task_comments VALUES (1, 1, 'Initial analysis completed', CURRENT_TIMESTAMP, 101);
INSERT INTO task_comments VALUES (2, 2, 'Waiting for assets', CURRENT_TIMESTAMP, 102);

INSERT INTO employee_profiles VALUES (1, 101, 'Senior Engineer', ARRAY['Java', 'SQL', 'AWS'], 10);
INSERT INTO employee_profiles VALUES (2, 102, 'Creative Lead', ARRAY['Figma', 'CSS', 'React'], 5);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1 AND end_date < CURRENT_DATE;
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';
UPDATE project_tasks SET priority = 3 WHERE assigned_to = 101;
UPDATE project_assignments SET hours_allocated = 50 WHERE role_name = 'Lead Architect';
UPDATE employee_profiles SET years_experience = years_experience + 1 WHERE employee_id = 101;
UPDATE projects SET client_name = 'Global Tech' WHERE client_name = 'TechCorp';
UPDATE task_comments SET comment_text = 'Urgent update needed' WHERE comment_id = 1;
UPDATE employees SET email = 'alice.smith@newdomain.com' WHERE employee_id = 101;
UPDATE departments SET location = 'Building C' WHERE department_id = 2;