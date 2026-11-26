DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS db_manager;
DROP USER IF EXISTS hr_analyst;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES project_categories(category_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline DATE,
    assigned_to_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    start_date DATE,
    hours_allocated INTEGER
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE system_logs (
    log_id INTEGER PRIMARY KEY,
    severity VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO db_manager;
GRANT SELECT, INSERT ON employee_performance TO hr_analyst;
GRANT SELECT ON employees TO hr_analyst;
GRANT SELECT ON departments TO hr_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 88000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', 75000);
INSERT INTO project_categories (category_id, category_name, priority_level) VALUES (1, 'Maintenance', 2);
INSERT INTO project_categories (category_id, category_name, priority_level) VALUES (2, 'Development', 1);
INSERT INTO project_categories (category_id, category_name, priority_level) VALUES (3, 'Research', 3);
INSERT INTO project_tasks (task_id, category_id, title, description) VALUES (1, 2, 'Database Migration', 'Migrate production database to new cluster');
INSERT INTO project_tasks (task_id, category_id, title, description) VALUES (2, 1, 'Bug Fixes', 'Resolve critical bugs in UI');
INSERT INTO project_tasks (task_id, category_id, title, description) VALUES (3, 3, 'AI Research', 'Evaluate new LLM models');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_allocated) VALUES (1, 101, 1, 40);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_allocated) VALUES (2, 102, 2, 20);
INSERT INTO employee_performance (review_id, employee_id, rating, comments) VALUES (1, 101, 5, 'Excellent');
INSERT INTO employee_performance (review_id, employee_id, rating, comments) VALUES (2, 102, 4, 'Very Good');
INSERT INTO system_logs (log_id, severity, message) VALUES (1, 'INFO', 'Database initialized successfully');
INSERT INTO system_logs (log_id, severity, message) VALUES (2, 'INFO', 'Users created and permissions assigned');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Full-Time';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10) DEFAULT 'Medium';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN is_finalized BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);