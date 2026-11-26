DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Finance', 'New York', 300000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Sales', 'Tokyo', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-10', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-05-05', 72000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2023-01-20', 95000);

INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Frontend Redesign', '2023-06-01', '2023-11-30', 'Planning', 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Cloud Infrastructure', '2023-02-15', '2023-08-15', 'Active', 1);

INSERT INTO tasks (project_id, assigned_to, task_description, due_date, estimated_hours, actual_hours) VALUES (1, 1, 'Schema Design', '2023-02-01', 40, 35);
INSERT INTO tasks (project_id, assigned_to, task_description, due_date, estimated_hours, actual_hours) VALUES (1, 2, 'Data Migration Script', '2023-03-01', 80, 75);
INSERT INTO tasks (project_id, assigned_to, task_description, due_date, estimated_hours, actual_hours) VALUES (2, 3, 'Design Mockups', '2023-07-01', 60, 50);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial design looks solid.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for production access.', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'UI Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(200);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(200);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN requires_review BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN testing_notes TEXT;

COMMIT;