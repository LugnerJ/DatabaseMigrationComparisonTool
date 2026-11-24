DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INT,
    is_full_time BOOLEAN DEFAULT TRUE,
    office_phone VARCHAR(20),
    emergency_contact_name VARCHAR(200)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    total_estimated_hours INT,
    priority_level INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to_id INT REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_points INT,
    actual_points INT,
    is_completed BOOLEAN DEFAULT FALSE,
    task_category VARCHAR(100)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    assignment_role VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;

GRANT SELECT ON TABLE departments TO employee_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO employee_user;
GRANT SELECT ON TABLE projects TO employee_user;
GRANT SELECT, UPDATE ON TABLE tasks TO employee_user;
GRANT SELECT, INSERT ON TABLE task_comments TO employee_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by_id INT;
ALTER TABLE tasks ADD COLUMN last_modified_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_alias VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workload_percentage INT;

INSERT INTO departments (name, code, location_city, budget) VALUES ('Engineering', 'ENG', 'Berlin', 500000);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Human Resources', 'HR', 'Munich', 200000);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Marketing', 'MKT', 'Hamburg', 300000);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Sales', 'SLS', 'Frankfurt', 400000);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Finance', 'FIN', 'Berlin', 250000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-02-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-05-20', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-03-10', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 4, '2018-11-01', 85000);

INSERT INTO projects (project_name, start_date, department_id, status, priority_level) VALUES ('Alpha', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, department_id, status, priority_level) VALUES ('Beta', '2023-02-01', 1, 'Planning', 2);
INSERT INTO projects (project_name, start_date, department_id, status, priority_level) VALUES ('Gamma', '2023-03-01', 3, 'In Progress', 3);

INSERT INTO tasks (project_id, title, assigned_to_id, is_completed) VALUES (1, 'Setup DB', 1, TRUE);
INSERT INTO tasks (project_id, title, assigned_to_id, is_completed) VALUES (1, 'API Design', 2, FALSE);
INSERT INTO tasks (project_id, title, assigned_to_id, is_completed) VALUES (3, 'Ad Campaign', 4, FALSE);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Great work on the setup');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Need more endpoints');

INSERT INTO project_assignments (project_id, employee_id, assignment_role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, assignment_role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, assignment_role) VALUES (3, 4, 'Manager');