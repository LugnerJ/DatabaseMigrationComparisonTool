DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    priority INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    task_name VARCHAR(255),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 80000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 85000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 2, '2019-07-10', 60000, 'Full-time');

INSERT INTO projects (title, description, start_date, end_date, department_id, priority) VALUES ('Alpha', 'Core infrastructure migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, department_id, priority) VALUES ('Beta', 'Market analysis tool', '2023-05-01', '2023-10-01', 3, 2);

INSERT INTO tasks (project_id, assigned_to, task_name, deadline, is_completed, estimated_hours) VALUES (1, 1, 'Setup DB', '2023-02-01 17:00:00', TRUE, 10);
INSERT INTO tasks (project_id, assigned_to, task_name, deadline, is_completed, estimated_hours) VALUES (1, 2, 'Setup API', '2023-03-01 17:00:00', FALSE, 20);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Migration looks good.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Working on the authentication layer.');

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 1, 'Lead Backend', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 2, 'Lead Frontend', '2023-01-05');

ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_id_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_dept_code VARCHAR(10);

-- Extended sequence of dummy updates to fill lines
UPDATE employees SET salary = salary + 1000 WHERE department_id = 1;
UPDATE projects SET priority = 5 WHERE priority = 1;
UPDATE tasks SET estimated_hours = 15 WHERE estimated_hours = 10;
UPDATE departments SET budget = budget + 5000 WHERE name = 'Engineering';
UPDATE employees SET status = 'Senior' WHERE salary > 80000;
UPDATE task_comments SET comment_text = 'Updated comment' WHERE id = 1;
UPDATE projects SET is_active = FALSE WHERE id = 2;
UPDATE tasks SET is_completed = TRUE WHERE id = 2;
UPDATE employees SET active = FALSE WHERE id = 3;
UPDATE departments SET location = 'Building F' WHERE id = 1;

-- Final cleanup of column updates
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;