DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_maintained DATE
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE department_resources TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_performance TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO read_only_user;
GRANT SELECT ON TABLE employees TO read_only_user;
GRANT SELECT ON TABLE projects TO read_only_user;
GRANT SELECT ON TABLE project_tasks TO read_only_user;
GRANT SELECT ON TABLE department_resources TO read_only_user;
GRANT SELECT ON TABLE employee_performance TO read_only_user;
GRANT SELECT ON TABLE project_assignments TO read_only_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('IT Support', 150000.00, 'Seattle');

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 92000, '2019-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 75000, '2021-06-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Bob', 'White', 'bob.white@example.com', 65000, '2022-09-01', 3);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 80000, '2018-11-12', 4);

INSERT INTO projects (project_name, start_date, end_date, priority) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority) VALUES ('Beta', '2023-02-01', '2023-06-01', 2);
INSERT INTO projects (project_name, start_date, end_date, priority) VALUES ('Gamma', '2023-03-15', '2023-09-30', 3);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Develop API', 1, '2023-05-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Design UI', 2, '2023-06-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (2, 'Market Research', 3, '2023-04-15');

INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintained) VALUES (1, 'Laptop', 20, '2023-01-10');
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintained) VALUES (1, 'Server', 5, '2023-02-20');
INSERT INTO department_resources (dept_id, resource_name, quantity, last_maintained) VALUES (2, 'Projector', 2, '2023-03-05');

INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (1, '2023-01-01', 5, 'Excellent work');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (2, '2023-01-01', 4, 'Very good performance');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (3, '2023-01-01', 3, 'Meeting expectations');

INSERT INTO project_assignments (emp_id, project_id, role, hours_allocated) VALUES (1, 1, 'Lead Dev', 40);
INSERT INTO project_assignments (emp_id, project_id, role, hours_allocated) VALUES (2, 1, 'UI Designer', 30);
INSERT INTO project_assignments (emp_id, project_id, role, hours_allocated) VALUES (3, 2, 'Strategist', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN supplier VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255)