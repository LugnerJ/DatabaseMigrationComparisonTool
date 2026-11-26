DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_level INTEGER
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    event_desc TEXT,
    recorded_at TIMESTAMP
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_alpha;
GRANT SELECT ON projects TO dev_user_alpha;

GRANT SELECT ON departments TO dev_user_beta;
GRANT SELECT, INSERT ON task_assignments TO dev_user_beta;
GRANT SELECT, INSERT, UPDATE ON project_logs TO dev_user_beta;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary_level) VALUES ('John', 'Doe', 'john@company.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, dept_id, salary_level) VALUES ('Jane', 'Smith', 'jane@company.com', 1, 6);

INSERT INTO projects (proj_name, start_date, end_date, priority, dept_id) VALUES ('Alpha Deployment', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (proj_name, start_date, end_date, priority, dept_id) VALUES ('Beta Campaign', '2023-06-01', '2023-09-01', 2, 2);

INSERT INTO tasks (proj_id, task_name, status, estimated_hours) VALUES (1, 'Database Migration', 'In Progress', 40);
INSERT INTO tasks (proj_id, task_name, status, estimated_hours) VALUES (1, 'API Development', 'Pending', 80);

INSERT INTO task_assignments (task_id, emp_id, assigned_date) VALUES (1, 1, CURRENT_TIMESTAMP);
INSERT INTO task_assignments (task_id, emp_id, assigned_date) VALUES (2, 2, CURRENT_TIMESTAMP);

INSERT INTO project_logs (proj_id, event_desc, recorded_at) VALUES (1, 'Project initialization completed', CURRENT_TIMESTAMP);
INSERT INTO project_logs (proj_id, event_desc, recorded_at) VALUES (2, 'Initial marketing survey launched', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;

UPDATE employees SET salary_level = salary_level + 1 WHERE dept_id = 1;
UPDATE projects SET is_active = FALSE WHERE end_date < CURRENT_DATE;

INSERT INTO project_logs (proj_id, event_desc, recorded_at) VALUES (1, 'Metadata update applied to employee table', CURRENT_TIMESTAMP);

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_assignments;
SELECT * FROM project_logs;

COMMIT;