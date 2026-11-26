DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
    estimated_hours INTEGER,
    client_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    salary INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE,
    birth_date DATE,
    emergency_contact VARCHAR(255),
    notes TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255),
    assignee_id INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    change_description TEXT,
    changed_by_user VARCHAR(100),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    score INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT,
    goal_met BOOLEAN,
    improvement_areas TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 250000.00, 'Chicago', 'SLS-002');
INSERT INTO projects (title, description, start_date, status, department_id, priority, client_name) VALUES ('Alpha System', 'Build core system', '2023-01-01', 'Active', 1, 1, 'Client A');
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 'Engineer', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 'Lead', 120000);
INSERT INTO project_tasks (project_id, name, assignee_id, complexity_level, priority_label) VALUES (1, 'Database Design', 1, 5, 'High');
INSERT INTO employee_performance (employee_id, review_date, score, reviewer_name, goal_met) VALUES (1, '2023-12-01', 90, 'Manager', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Backend Dev', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Project Lead', 100);
INSERT INTO task_history (task_id, change_description, changed_by_user) VALUES (1, 'Initial creation', 'system');
UPDATE employees SET salary = 95000 WHERE id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE departments SET budget = 550000.00 WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE employee_performance SET training_required = TRUE WHERE score < 70;
UPDATE projects SET priority = 2 WHERE department_id = 2;
UPDATE employees SET job_title = 'Senior Engineer' WHERE id = 1;
UPDATE project_assignments SET end_date = '2024-12-31' WHERE is_lead = TRUE;
UPDATE departments SET location = 'San Francisco' WHERE name = 'Engineering';
UPDATE task_history SET changed_by_user = 'admin' WHERE id = 1;
DELETE FROM employee_performance WHERE score = 0;
DELETE FROM project_assignments WHERE allocation_percentage = 0;
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary, address) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 'Sales Rep', 60000, '789 Pine St');
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary, address) VALUES ('Bob', 'White', 'bob@example.com', 2, 'Sales Manager', 85000, '321 Oak St');
INSERT INTO projects (title, description, start_date, status, department_id, priority, client_name) VALUES ('Beta System', 'Marketing rollout', '2023-06-01', 'Active', 2, 3, 'Client B');
INSERT INTO project_tasks (project_id, name, assignee_id, complexity_level, priority_label) VALUES (2, 'Campaign Setup', 3, 3, 'Medium');
INSERT INTO project_tasks (project_id, name, assignee_id, complexity_level, priority_label) VALUES (2, 'Review Analytics', 4, 4, 'High');
UPDATE projects SET estimated_hours = 200 WHERE id = 1;
UPDATE projects SET estimated_hours = 150 WHERE id = 2;
UPDATE departments SET name = 'Corporate Engineering' WHERE id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE project_tasks SET description = 'Update the schema' WHERE name = 'Database Design';
UPDATE employee_performance SET comments = 'Exceeded expectations' WHERE score > 85;
UPDATE project_assignments SET role_description = 'Senior Backend' WHERE employee_id = 1;
UPDATE employees SET notes = 'Promoted in Q3' WHERE id = 1;
UPDATE projects SET is_active = FALSE WHERE status = 'Completed';
UPDATE departments SET budget = budget + 10000 WHERE name = 'Sales';
DELETE FROM employees WHERE email = 'test@test.com';
DELETE FROM project_tasks WHERE complexity_level > 10;
DELETE FROM projects WHERE status = 'Archived';
UPDATE employees SET address = '123 Main St' WHERE id = 1;
UPDATE employees SET address = '456 Elm St' WHERE id = 2;
UPDATE employees SET address = '789 Pine St' WHERE id = 3;
UPDATE employees SET address = '321 Oak St' WHERE id = 4;
UPDATE project_tasks SET priority_label = 'Critical' WHERE name = 'Database Design';
UPDATE project_tasks SET priority_label = 'Low' WHERE name = 'Campaign Setup';
UPDATE project_tasks SET priority_label = 'Medium' WHERE name = 'Review Analytics';
UPDATE employee_performance SET training_required = FALSE WHERE score >= 70;
UPDATE employee_performance SET goal_met = FALSE WHERE score < 50;
UPDATE project_assignments SET is_lead = TRUE WHERE employee_id = 4;
UPDATE departments SET location = 'Chicago Office' WHERE id = 2;
UPDATE projects SET priority = 1 WHERE title = 'Alpha System';
UPDATE employees SET hire_date = '2022-01-15' WHERE id = 1;
UPDATE employees SET hire_date = '2022-02-20' WHERE id = 2;
UPDATE employees SET hire_date = '2023-03-10' WHERE id = 3;
UPDATE employees SET hire_date = '2023-04-05' WHERE id = 4;
UPDATE task_history SET change_description = 'Updated status to completed' WHERE task_id = 1;
UPDATE task_history SET change_description = 'Initial task setup' WHERE task_id = 2;
UPDATE projects SET client_name = 'Mega Corp' WHERE client_name = 'Client A';
UPDATE projects SET client_name = 'Small Biz Inc' WHERE client_name = 'Client B';
UPDATE project_tasks SET due_date = '2024-06-01' WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2024-07-01' WHERE project_id = 2;
UPDATE employee_performance SET review_date = '2024-01-15' WHERE employee_id = 1;
UPDATE employee_performance SET review_date = '2024-01-20' WHERE employee_id = 2;
UPDATE project_assignments SET assigned_date = '2023-01-10' WHERE project_id = 1;
UPDATE project_assignments SET assigned_date = '2023-06-15' WHERE project_id = 2;
UPDATE departments SET budget = 600000 WHERE id = 1;
UPDATE departments SET budget = 300000 WHERE id = 2;
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET status = 'In Progress' WHERE status = 'Active';
UPDATE employees SET is_full_time = TRUE WHERE id < 10;
UPDATE projects SET end_date = '2024-12-31' WHERE status = 'In Progress';
UPDATE project_tasks SET complexity_level = 6 WHERE name = 'Database Design';
UPDATE task_history SET changed_by_user = 'manager' WHERE id > 0;
UPDATE employees SET notes = 'Excellent performance' WHERE salary > 100000;
UPDATE projects SET description = 'Core platform infrastructure' WHERE id = 1;
UPDATE projects SET description = 'Marketing and sales funnel' WHERE id = 2;
UPDATE employee_performance SET improvement_areas = 'None' WHERE score > 90;
UPDATE project_assignments SET allocation_percentage = 50 WHERE employee_id = 2;
UPDATE project_tasks SET description = 'Ensure reliability' WHERE id = 1;
UPDATE project_tasks SET description = 'Improve visibility' WHERE id = 2;
UPDATE departments SET location = 'New York HQ' WHERE name = 'Engineering';
UPDATE employees SET job_title = 'Lead Sales' WHERE id = 4;
UPDATE project_assignments SET role_description = 'Assistant' WHERE employee_id = 3;
UPDATE employees SET birth_date = '1990-05-15' WHERE id = 1;
UPDATE employees SET birth_date = '1985-08-22' WHERE id = 2;
UPDATE employees SET birth_date = '1992-12-01' WHERE id = 3;
UPDATE employees SET birth_date = '1988-03-30' WHERE id = 4;
UPDATE employee_performance SET reviewer_name = 'Alice Brown' WHERE reviewer_name = 'Manager';
UPDATE projects SET priority = 5 WHERE id = 1;
UPDATE projects SET priority = 4 WHERE id = 2;
UPDATE task_history SET changed_by_user = 'system_admin' WHERE changed_by_user = 'admin';
UPDATE project_tasks SET is_completed = FALSE WHERE id = 2;
UPDATE project_assignments SET end_date = '2025-01-01' WHERE id = 1;
UPDATE project_assignments SET end_date = '2025-06-01' WHERE id = 2;
UPDATE employees SET email = 'john.d@example.com' WHERE email = 'john.doe@example.com';
UPDATE employees SET email = 'jane.s@example.com' WHERE email = 'jane.smith@example.com';
UPDATE departments SET name = 'Eng' WHERE name = 'Corporate Engineering';
UPDATE departments SET name = 'Sales Dept' WHERE name = 'Sales';
UPDATE projects SET client_name = 'Alpha Corp' WHERE client_name = 'Mega Corp';
UPDATE projects SET client_name = 'Beta Corp' WHERE client_name = 'Small Biz Inc';
UPDATE employee_performance SET score = 95 WHERE employee_id = 1;
UPDATE employee_performance SET score = 80 WHERE employee_id = 2;
UPDATE project_tasks SET complexity_level = 7 WHERE id = 1;
UPDATE project_tasks SET complexity_level = 2 WHERE id = 2