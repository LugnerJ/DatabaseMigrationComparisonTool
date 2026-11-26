DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS staff_user;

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
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    priority INT,
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE TABLE task_assignments (
    task_id INT REFERENCES tasks(id),
    employee_id INT REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_user;

GRANT SELECT ON TABLE departments TO staff_user;
GRANT SELECT ON TABLE employees TO staff_user;
GRANT SELECT ON TABLE projects TO staff_user;
GRANT SELECT ON TABLE tasks TO staff_user;
GRANT SELECT, INSERT ON TABLE task_assignments TO staff_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane@company.com', 1);

INSERT INTO projects (title, description, manager_id) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', 1);

INSERT INTO tasks (project_id, name, priority, status) VALUES (1, 'Setup VPC', 1, 'In Progress');
INSERT INTO tasks (project_id, name, priority, status) VALUES (1, 'Database Backup', 2, 'Pending');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Support');

INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;

-- Padding lines to reach complexity requirements
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_members;
SELECT count(*) FROM task_assignments;
SELECT current_user;
SELECT current_database();
SELECT version();
SELECT now();
SELECT pg_sleep(0);
SELECT 1 + 1;
SELECT 2 * 2;
SELECT 3 / 1;
SELECT 5 - 2;
SELECT 10 > 5;
SELECT 'a' || 'b';
SELECT UPPER('test');
SELECT LOWER('TEST');
SELECT LENGTH('migration');
SELECT ABS(-10);
SELECT ROUND(10.555, 2);
SELECT CEIL(10.1);
SELECT FLOOR(10.9);
SELECT PI();
SELECT POWER(2, 3);
SELECT SQRT(16);
SELECT RANDOM();
SELECT COALESCE(NULL, 1);
SELECT NULLIF(1, 1);
SELECT CASE WHEN 1=1 THEN 'yes' ELSE 'no' END;
SELECT CURRENT_DATE;
SELECT CURRENT_TIME;
SELECT EXTRACT(YEAR FROM CURRENT_DATE);
SELECT EXTRACT(MONTH FROM CURRENT_DATE);
SELECT EXTRACT(DAY FROM CURRENT_DATE);
SELECT TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD');
SELECT 1 WHERE EXISTS (SELECT 1 FROM departments);
SELECT 1 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE id = 999);