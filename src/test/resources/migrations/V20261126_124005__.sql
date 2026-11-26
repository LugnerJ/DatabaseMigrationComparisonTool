DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Database Migration', 'Migrating to PG 16', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Ad Campaign', 'Social media launch', '2023-06-01', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date) VALUES (1, 'Schema Design', 1, 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date) VALUES (1, 'Data Import', 2, 2, '2023-03-01');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date) VALUES (2, 'Design Banners', 3, 1, '2023-07-01');

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE employees SET phone_number = '555-0101', office_number = 101 WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', office_number = 102 WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103', office_number = 201 WHERE emp_id = 3;
UPDATE projects SET category = 'IT' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'mkt@company.com' WHERE dept_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('departments', 'INSERT', 'admin');

CREATE TABLE project_budgets (
    budget_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2),
    fiscal_year INTEGER
);

INSERT INTO project_budgets (project_id, allocated_amount, spent_amount, fiscal_year) VALUES (1, 50000, 15000, 2023);
INSERT INTO project_budgets (project_id, allocated_amount, spent_amount, fiscal_year) VALUES (2, 25000, 5000, 2023);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT
);

INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_employees', '500');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('company_name', 'Tech Corp');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');

CREATE TABLE user_preferences (
    pref_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    theme VARCHAR(20),
    notifications_enabled BOOLEAN
);

INSERT INTO user_preferences (emp_id, theme, notifications_enabled) VALUES (1, 'dark', true);
INSERT INTO user_preferences (emp_id, theme, notifications_enabled) VALUES (2, 'light', false);

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    timezone VARCHAR(50)
);

INSERT INTO office_locations (city, country, timezone) VALUES ('New York', 'USA', 'EST');
INSERT INTO office_locations (city, country, timezone) VALUES ('London', 'UK', 'GMT');

CREATE TABLE employee_skills (
    skill_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER
);

INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (1, 'SQL', 5);
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (1, 'Python', 4);
INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (2, 'Java', 3);

CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(100),
    service_type VARCHAR(100)
);

INSERT INTO vendor_contacts (company_name, contact_person, service_type) VALUES ('CloudServer', 'John Doe', 'Hosting');
INSERT INTO vendor_contacts (company_name, contact_person, service_type) VALUES ('SoftWareInc', 'Jane Doe', 'Licensing');

CREATE TABLE hardware_inventory (
    hardware_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    serial_number VARCHAR(100)
);

INSERT INTO hardware_inventory (item_name, assigned_to, serial_number) VALUES ('Laptop', 1, 'SN001');
INSERT INTO hardware_inventory (item_name, assigned_to, serial_number) VALUES ('Laptop', 2, 'SN002');

CREATE TABLE project_risks (
    risk_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    severity VARCHAR(20)
);

INSERT INTO project_risks (project_id, description, severity) VALUES (1, 'Data loss', 'high');
INSERT INTO project_risks (project_id, description, severity) VALUES (2, 'Delay in ad delivery', 'medium');