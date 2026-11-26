DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS dev_admin;
DROP USER IF EXISTS reporting_user;
CREATE USER dev_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    salary INT,
    hire_date DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assignee_id INT REFERENCES employees(id),
    title VARCHAR(200),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    log_message TEXT,
    severity_level INT,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
GRANT SELECT, INSERT, UPDATE ON departments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON employees TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON projects TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO reporting_user;
GRANT SELECT ON project_logs TO reporting_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO dev_admin;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 150000.00, 'Building B', 'HR01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, '2023-01-15', '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000, '2022-11-20', '555-0102');
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id, status, budget_estimate) VALUES ('Cloud Migration', 'Migrate on-premise servers to cloud.', '2024-01-01', '2024-12-31', 1, 2, 'In Progress', 250000);
INSERT INTO tasks (project_id, assignee_id, title, description, due_date, status, estimated_hours, complexity_score) VALUES (1, 1, 'Setup VPC', 'Configure VPC and subnets.', '2024-02-01', 'Completed', 40, 5);
INSERT INTO tasks (project_id, assignee_id, title, description, due_date, status, estimated_hours, complexity_score) VALUES (1, 2, 'Load Balancing', 'Configure HA load balancers.', '2024-03-01', 'Pending', 80, 8);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'VPC successfully initialized.', 1);
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Network latency detected.', 2);
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 200000.00, 'Building C', 'MKT01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 300000.00, 'Building D', 'FIN01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 400000.00, 'Building E', 'SAL01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 70000, '2023-05-10', '555-0201');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, 75000, '2023-06-15', '555-0301');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, 80000, '2023-07-20', '555-0401');
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id, status, budget_estimate) VALUES ('Market Analysis', 'Quarterly trend analysis.', '2024-04-01', '2024-06-30', 2, 3, 'Planned', 50000);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id, status, budget_estimate) VALUES ('Financial Audit', 'End of year financial review.', '2024-10-01', '2024-12-31', 1, 5, 'Planned', 100000);
INSERT INTO tasks (project_id, assignee_id, title, description, due_date, status, estimated_hours, complexity_score) VALUES (2, 3, 'Survey Data', 'Collect customer feedback.', '2024-05-01', 'Planned', 20, 3);
INSERT INTO tasks (project_id, assignee_id, title, description, due_date, status, estimated_hours, complexity_score) VALUES (3, 5, 'Audit Report', 'Compile final audit findings.', '2024-12-15', 'Planned', 120, 10);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Lead');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (2, 'Market Survey initiated.', 1);
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (3, 'Audit file structure created.', 1);