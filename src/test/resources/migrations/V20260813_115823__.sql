DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO projects (title, description, manager_id, priority) VALUES ('Alpha', 'Migration project', 1, 1);
INSERT INTO projects (title, description, manager_id, priority) VALUES ('Beta', 'Research project', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status) VALUES (1, 'Setup DB', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_name, assigned_to, status) VALUES (1, 'Refactor API', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, status) VALUES (2, 'Gather Data', 2, 'Pending');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Berlin', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Paris', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@corp.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob@corp.com', 4, 85000);
INSERT INTO projects (title, description, manager_id, priority) VALUES ('Gamma', 'Recruitment tool', 3, 3);
INSERT INTO projects (title, description, manager_id, priority) VALUES ('Delta', 'Sales Dashboard', 4, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status) VALUES (3, 'Design UI', 3, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, status) VALUES (4, 'Sync API', 4, 'Pending');
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'John';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Jane';
UPDATE departments SET manager_name = 'Alice Brown' WHERE name = 'HR';
UPDATE departments SET manager_name = 'Bob White' WHERE name = 'Sales';
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Charlie', 'Green', 'charlie@corp.com', 2, 60000, '555-0199');
INSERT INTO projects (title, description, manager_id, priority, category) VALUES ('Epsilon', 'Marketing Campaign', 1, 2, 'Outreach');
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, priority_level) VALUES (1, 'Finalize Audit', 1, 'Pending', 5);
UPDATE projects SET cost_estimate = 50000.00 WHERE title = 'Alpha';
UPDATE projects SET cost_estimate = 25000.00 WHERE title = 'Beta';
UPDATE projects SET cost_estimate = 15000.00 WHERE title = 'Gamma';
UPDATE projects SET cost_estimate = 40000.00 WHERE title = 'Delta';
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
UPDATE departments SET department_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET department_code = 'MKT' WHERE name = 'Marketing';
UPDATE departments SET department_code = 'HRD' WHERE name = 'HR';
UPDATE departments SET department_code = 'SLS' WHERE name = 'Sales';
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE project_tasks SET complexity_score = 10 WHERE status = 'Completed';
UPDATE project_tasks SET complexity_score = 5 WHERE status = 'In Progress';
UPDATE project_tasks SET complexity_score = 1 WHERE status = 'Pending';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
UPDATE projects SET completion_percentage = 80 WHERE title = 'Alpha';
UPDATE projects SET completion_percentage = 40 WHERE title = 'Beta';
UPDATE projects SET completion_percentage = 20 WHERE title = 'Gamma';
UPDATE projects SET completion_percentage = 10 WHERE title = 'Delta';
ALTER TABLE project_tasks ADD COLUMN hours_spent NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
INSERT INTO departments (name, location, budget, department_code) VALUES ('Support', 'Tokyo', 200000.00, 'SUP');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Blue', 'david@corp.com', 5, 55000);
INSERT INTO projects (title, description, manager_id, priority, category) VALUES ('Zeta', 'Support System', 5, 2, 'Service');
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, priority_level) VALUES (5, 'Ticket Queue', 5, 'Pending', 3);
ALTER TABLE employees ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
UPDATE projects SET objective = 'Efficiency Improvement' WHERE title = 'Alpha';
UPDATE projects SET objective = 'Market Research' WHERE title = 'Beta';
UPDATE projects SET objective = 'Employee Retention' WHERE title = 'Gamma';
UPDATE projects SET objective = 'Revenue Growth' WHERE title = 'Delta';
UPDATE projects SET objective = 'Customer Satisfaction' WHERE title = 'Zeta';
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN compliance_check BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
COMMIT;