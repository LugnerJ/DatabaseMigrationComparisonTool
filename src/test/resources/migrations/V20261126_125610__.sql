DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    status_code VARCHAR(10)
);
CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    biography TEXT,
    skills TEXT[],
    years_experience INTEGER,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(150),
    assigned_employee_id INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, status_code) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'ACTIVE');
INSERT INTO employees (first_name, last_name, email, department_id, status_code) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 'ACTIVE');
INSERT INTO projects (title, description, start_date, priority_level) VALUES ('Database Migration', 'Migrate legacy data to PostgreSQL 16', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, priority_level) VALUES ('Employee Portal', 'New web interface for staff', '2023-06-01', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_employee_id, status) VALUES (1, 'Schema Design', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, assigned_employee_id, status) VALUES (1, 'Data Validation', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, assigned_employee_id, status) VALUES (2, 'Design Docs', 2, 'COMPLETED');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'HR Coordinator');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
INSERT INTO employee_profiles (employee_id, biography, skills, years_experience, internal_rank) VALUES (1, 'Senior backend expert', ARRAY['SQL', 'Java', 'Python'], 10, 5);
INSERT INTO employee_profiles (employee_id, biography, skills, years_experience, internal_rank) VALUES (2, 'HR operations specialist', ARRAY['Communication', 'Excel'], 5, 3);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE projects SET budget_allocated = 75000.00 WHERE id = 1;
UPDATE projects SET budget_allocated = 30000.00 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 15 WHERE id = 3;
UPDATE departments SET manager_id = 1 WHERE id = 1;
UPDATE departments SET manager_id = 2 WHERE id = 2;