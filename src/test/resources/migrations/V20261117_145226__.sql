DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO project_manager;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Tokyo', 2500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 3000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Paris', 900000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-03-22', 72000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2018-11-05', 110000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Edward', 'Norton', 'edward@company.com', '2022-02-20', 60000, 4);

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Global Branding', 'Rebrand identity', '2023-03-01', '2023-09-01', 4, 'planned');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Sales Audit', 'Q3 financial review', '2023-07-01', '2023-08-01', 5, 'in-progress');

INSERT INTO project_tasks (project_id, task_name, priority, completed, due_date) VALUES (1, 'Backup databases', 1, TRUE, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, completed, due_date) VALUES (1, 'Configure VPC', 1, FALSE, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, completed, due_date) VALUES (2, 'Design logos', 2, FALSE, '2023-04-01');
INSERT INTO project_tasks (project_id, task_name, priority, completed, due_date) VALUES (2, 'Website mockups', 2, FALSE, '2023-05-01');
INSERT INTO project_tasks (project_id, task_name, priority, completed, due_date) VALUES (3, 'Collect invoices', 3, TRUE, '2023-07-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employees SET active = TRUE WHERE salary > 0;
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE priority = 3;

GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;

SELECT * FROM employees WHERE salary > 80000;
SELECT d.name, COUNT(e.id) FROM departments d LEFT JOIN employees e ON d.id = e.department_id GROUP BY d.name;
SELECT p.title, t.task_name FROM projects p JOIN project_tasks t ON p.id = t.project_id WHERE t.completed = FALSE;

COMMIT;