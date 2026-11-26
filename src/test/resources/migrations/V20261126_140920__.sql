DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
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
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    salary_grade INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1200000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 'Active', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-10', 2, 'Active', 4);
INSERT INTO projects (title, start_date, department_id, priority, description) VALUES ('Cloud Migration', '2023-06-01', 1, 1, 'Migrating on-prem servers to AWS');
INSERT INTO projects (title, start_date, department_id, priority, description) VALUES ('Office Renovation', '2023-09-01', 2, 2, 'Refurbishing London office');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Coordinator');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Audit Inventory', 1, '2023-12-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Draft Blueprints', 2, '2023-11-15', 20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
INSERT INTO departments (name, location, budget, internal_code, head_count) VALUES ('Operations', 'Tokyo', 3000000.00, 'OPS-001', 15);
INSERT INTO departments (name, location, budget, internal_code, head_count) VALUES ('Marketing', 'Paris', 2500000.00, 'MKT-001', 12);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade, phone_number) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-05-20', 3, 'Active', 3, '555-0101');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade, phone_number) VALUES ('Bob', 'White', 'bob.w@corp.com', '2022-07-15', 4, 'Active', 3, '555-0102');
INSERT INTO projects (title, start_date, department_id, priority, description, budget_approved) VALUES ('Market Expansion', '2024-01-01', 4, 3, 'Penetrate Asian markets', TRUE);
INSERT INTO projects (title, start_date, department_id, priority, description, budget_approved) VALUES ('Internal Tooling', '2024-02-01', 3, 2, 'Improve internal workflow', FALSE);
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 4, 'Lead Developer');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_score) VALUES (3, 'Analyze Competitors', 3, '2024-03-01', 80, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_score) VALUES (4, 'Build UI', 4, '2024-04-01', 120, 8);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_city VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
UPDATE projects SET category = 'IT' WHERE id = 1;
UPDATE projects SET category = 'Facilities' WHERE id = 2;
UPDATE projects SET category = 'Marketing' WHERE id = 3;
UPDATE projects SET category = 'Software' WHERE id = 4;
UPDATE project_tasks SET difficulty_level = 3 WHERE id = 1;
UPDATE project_tasks SET difficulty_level = 2 WHERE id = 2;
UPDATE project_tasks SET difficulty_level = 5 WHERE id = 3;
UPDATE project_tasks SET difficulty_level = 4 WHERE id = 4;
INSERT INTO departments (name, location, budget, internal_code, head_count) VALUES ('Legal', 'Berlin', 800000.00, 'LGL-001', 5);
INSERT INTO departments (name, location, budget, internal_code, head_count) VALUES ('Sales', 'Toronto', 4000000.00, 'SLS-001', 20);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade, phone_number, address_city) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', '2019-11-11', 5, 'Active', 6, '555-0999', 'Berlin');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade, phone_number, address_city) VALUES ('Diana', 'Prince', 'diana.p@corp.com', '2020-08-05', 6, 'Active', 7, '555-0888', 'Toronto');
INSERT INTO projects (title, start_date, department_id, priority, description, budget_approved, category) VALUES ('Compliance Review', '2024-05-01', 5, 1, 'Review GDPR standards', TRUE, 'Legal');
INSERT INTO projects (title, start_date, department_id, priority, description, budget_approved, category) VALUES ('Sales Strategy', '2024-06-01', 6, 2, 'Q3 outreach program', TRUE, 'Sales');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 5, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (6, 6, 'Strategy Head');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_score, difficulty_level) VALUES (5, 'Update Policy', 5, '2024-07-01', 50, 9, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_score, difficulty_level) VALUES (6, 'Sales Pitch', 6, '2024-08-01', 30, 7, 2);
UPDATE employees SET address_street = 'Main St 1' WHERE id = 1;
UPDATE employees SET address_street = 'Second Ave 2' WHERE id = 2;
UPDATE employees SET address_street = 'Third Blvd 3' WHERE id = 3;
UPDATE employees SET address_street = 'Fourth Ln 4' WHERE id = 4;
UPDATE employees SET address_street = 'Fifth Rd 5' WHERE id = 5;
UPDATE employees SET address_street = 'Sixth Dr 6' WHERE id = 6;
GRANT SELECT ON departments TO project_lead;
GRANT SELECT ON employees TO project_lead;