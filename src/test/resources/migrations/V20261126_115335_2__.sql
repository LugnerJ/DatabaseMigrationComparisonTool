DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    biography TEXT,
    skills_list TEXT[],
    last_login_date TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    managed_by_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    notes TEXT
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);

INSERT INTO departments (department_id, department_name, office_location, budget_allocation, internal_code) 
VALUES (1, 'Research', 'Building A', 500000.00, 'RSCH-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, internal_code) 
VALUES (2, 'Development', 'Building B', 750000.00, 'DEVL-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, internal_code) 
VALUES (3, 'Human Resources', 'Building C', 200000.00, 'HR-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, internal_code) 
VALUES (4, 'Marketing', 'Building D', 300000.00, 'MKTG-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, internal_code) 
VALUES (5, 'Sales', 'Building E', 450000.00, 'SALE-01');

INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_id, phone_number) 
VALUES (101, 'John', 'Doe', 'john.doe@example.com', 5, 1, '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_id, phone_number) 
VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 6, 2, '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_id, phone_number) 
VALUES (103, 'Bob', 'Johnson', 'bob.johnson@example.com', 4, 2, '555-0103');
INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_id, phone_number) 
VALUES (104, 'Alice', 'Brown', 'alice.brown@example.com', 5, 3, '555-0104');
INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_id, phone_number) 
VALUES (105, 'Charlie', 'Davis', 'charlie.davis@example.com', 3, 4, '555-0105');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by_employee_id, priority_score) 
VALUES (5001, 'AI Research', '2023-01-01', '2024-12-31', 'Active', 101, 10);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by_employee_id, priority_score) 
VALUES (5002, 'Database Migration', '2023-06-01', '2023-12-01', 'Planning', 102, 8);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by_employee_id, priority_score) 
VALUES (5003, 'Cloud Infrastructure', '2023-09-01', '2024-09-01', 'Active', 103, 9);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, is_completed, due_date) 
VALUES (5001, 'Data Collection', 120, 1, FALSE, '2023-10-15');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, is_completed, due_date) 
VALUES (5002, 'Schema Mapping', 80, 2, FALSE, '2023-11-20');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level, is_completed, due_date) 
VALUES (5003, 'Service Configuration', 200, 1, FALSE, '2023-12-30');

INSERT INTO employee_profiles (employee_id, biography, skills_list, last_login_date, emergency_contact) 
VALUES (101, 'Expert in AI systems.', ARRAY['Python', 'Tensorflow'], CURRENT_TIMESTAMP, 'Alice Doe');
INSERT INTO employee_profiles (employee_id, biography, skills_list, last_login_date, emergency_contact) 
VALUES (102, 'Full stack engineer.', ARRAY['Java', 'SQL', 'PostgreSQL'], CURRENT_TIMESTAMP, 'Robert Smith');
INSERT INTO employee_profiles (employee_id, biography, skills_list, last_login_date, emergency_contact) 
VALUES (103, 'Network specialist.', ARRAY['AWS', 'Linux'], CURRENT_TIMESTAMP, 'Sarah Johnson');

INSERT INTO project_assignments (employee_id, task_id, assigned_date, notes) 
VALUES (101, 1, '2023-09-05', 'Main researcher');
INSERT INTO project_assignments (employee_id, task_id, assigned_date, notes) 
VALUES (102, 2, '2023-09-06', 'Lead architect');
INSERT INTO project_assignments (employee_id, task_id, assigned_date, notes) 
VALUES (103, 3, '2023-09-07', 'System deployment');

ALTER TABLE employee_profiles ADD COLUMN language_proficiency TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;

UPDATE departments SET department_head_id = 101 WHERE department_id = 1;
UPDATE departments SET department_head_id = 102 WHERE department_id = 2;
UPDATE departments SET department_head_id = 104 WHERE department_id = 3;
UPDATE departments SET department_head_id = 105 WHERE department_id = 4;
UPDATE projects SET version_number = 1 WHERE project_id BETWEEN 5001 AND 5003;
UPDATE project_assignments SET workload_percent = 100;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT[];