DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INT,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    priority_level INT,
    status VARCHAR(50),
    documentation_link TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_lead_id INT REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    completion_percentage INT,
    estimated_hours INT,
    actual_hours INT,
    priority_order INT,
    task_description TEXT
);
CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    join_date DATE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    log_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INT,
    source_module VARCHAR(100),
    user_context VARCHAR(100),
    ip_address VARCHAR(45)
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT ON project_members TO dev_user;
GRANT ALL PRIVILEGES ON TABLE system_logs TO dev_user;
INSERT INTO departments (name, code, location_city, budget) VALUES ('Engineering', 'ENG', 'New York', 500000);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Marketing', 'MKT', 'San Francisco', 250000);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Sales', 'SLS', 'Chicago', 300000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 85000, 'Junior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'Marketing Specialist');
INSERT INTO projects (project_name, department_id, status, priority_level) VALUES ('Cloud Migration', 1, 'Active', 1);
INSERT INTO projects (project_name, department_id, status, priority_level) VALUES ('Q4 Campaign', 2, 'Planning', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, estimated_hours) VALUES (1, 'Database Setup', 1, 100, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, estimated_hours) VALUES (1, 'API Integration', 2, 50, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage, estimated_hours) VALUES (2, 'Social Media Post', 3, 0, 5);
INSERT INTO project_members (project_id, employee_id, role_name, join_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role_name, join_date) VALUES (1, 2, 'Developer', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role_name, join_date) VALUES (2, 3, 'Lead', '2023-02-01');
INSERT INTO system_logs (event_type, log_message, severity_level, source_module) VALUES ('INFO', 'Server Initialization', 1, 'Main');
INSERT INTO system_logs (event_type, log_message, severity_level, source_module) VALUES ('WARN', 'High Memory Usage', 2, 'Monitor');
INSERT INTO system_logs (event_type, log_message, severity_level, source_module) VALUES ('ERROR', 'Connection Timeout', 3, 'Database');
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE departments ADD COLUMN internal_mail_id VARCHAR(50);
INSERT INTO system_logs (event_type, log_message, severity_level, source_module) VALUES ('MIGRATE', 'Schema Upgrade Applied', 1, 'System');
INSERT INTO system_logs (event_type, log_message, severity_level, source_module) VALUES ('INFO', 'Tables Extended', 1, 'Migration');
UPDATE employees SET is_verified = TRUE WHERE id = 1;
UPDATE employees SET is_verified = TRUE WHERE id = 2;
UPDATE employees SET is_verified = TRUE WHERE id = 3;
UPDATE project_tasks SET difficulty_score = 5 WHERE completion_percentage = 100;
UPDATE project_tasks SET difficulty_score = 8 WHERE completion_percentage = 50;
UPDATE project_tasks SET difficulty_score = 3 WHERE completion_percentage = 0;
COMMIT;