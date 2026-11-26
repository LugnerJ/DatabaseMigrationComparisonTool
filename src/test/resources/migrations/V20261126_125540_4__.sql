DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS db_manager;
DROP USER IF EXISTS db_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_name VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO db_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO db_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bwhite@corp.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Black', 'cblack@corp.com', 4, 85000);

INSERT INTO projects (project_name, status, manager_id) VALUES ('Alpha System', 'In Progress', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Beta Release', 'Planned', 2);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Gamma Migration', 'Completed', 5);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Requirements Gathering', '2024-01-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Design Phase', '2024-02-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Initial Sprint', '2024-03-01');

INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to) VALUES (1, 'Collect requirements', 1, 1);
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to) VALUES (1, 'Draft specs', 2, 2);
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to) VALUES (2, 'Architecture design', 1, 1);

INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 1, 'Lead Developer', 40);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (2, 1, 'QA Engineer', 30);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (3, 2, 'Designer', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE audit_logs ADD COLUMN severity INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO audit_logs (event_type, user_name, severity, details) VALUES ('CREATE', 'admin', 1, 'Initial schema migration completed');
INSERT INTO audit_logs (event_type, user_name, severity, details) VALUES ('INSERT', 'admin', 2, 'Seeded initial data');
INSERT INTO audit_logs (event_type, user_name, severity, details) VALUES ('ALTER', 'admin', 3, 'Extended table schemas');

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT count(*) FROM employees GROUP BY department_id;
SELECT d.name, avg(e.salary) FROM employees e JOIN departments d ON e.department_id = d.department_id GROUP BY d.name;
SELECT p.project_name, count(t.task_id) FROM projects p LEFT JOIN project_milestones m ON p.project_id = m.project_id LEFT JOIN project_tasks t ON m.milestone_id = t.milestone_id GROUP BY p.project_name;
SELECT e.first_name, e.last_name, p.project_name FROM employees e INNER JOIN project_assignments a ON e.employee_id = a.employee_id INNER JOIN projects p ON a.project_id = p.project_id;
SELECT * FROM audit_logs ORDER BY execution_time DESC LIMIT 10;