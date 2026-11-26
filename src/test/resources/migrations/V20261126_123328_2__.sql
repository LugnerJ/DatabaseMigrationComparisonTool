DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    biography TEXT,
    skills TEXT[],
    years_of_experience INTEGER DEFAULT 0,
    emergency_contact VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS salary INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocation INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level VARCHAR(20);
INSERT INTO departments (name, location_code, budget) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (name, location_code, budget) VALUES ('Human Resources', 'HR-01', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000);
INSERT INTO projects (title, start_date, department_id, budget_allocation) VALUES ('Database Migration', '2023-10-01', 1, 50000);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours, complexity_level) VALUES (1, 'Schema Design', 'Create core tables', 40, 'High');
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours, complexity_level) VALUES (1, 'User Roles', 'Setup RBAC', 20, 'Medium');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Developer');
INSERT INTO employee_profiles (employee_id, biography, skills, years_of_experience) VALUES (1, 'Experienced lead.', ARRAY['PostgreSQL', 'Python', 'Docker'], 10);
INSERT INTO employee_profiles (employee_id, biography, skills, years_of_experience) VALUES (2, 'Hardworking dev.', ARRAY['SQL', 'Java'], 3);
UPDATE employees SET status = 'active' WHERE status IS NULL;
UPDATE projects SET is_active = TRUE WHERE end_date IS NULL;
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Schema Design';
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE project_tasks SET estimated_hours = estimated_hours + 10 WHERE complexity_level = 'High';
UPDATE employee_profiles SET years_of_experience = years_of_experience + 1 WHERE employee_id = 1;
UPDATE projects SET title = 'Database Migration 2024' WHERE id = 1;
UPDATE departments SET location_code = 'ENG-02' WHERE name = 'Engineering';
UPDATE employees SET last_name = 'Smith-Wesson' WHERE email = 'alice@company.com';
UPDATE project_tasks SET description = 'Complete migration of data' WHERE task_name = 'Schema Design';
UPDATE project_members SET role_name = 'Senior Architect' WHERE employee_id = 1;
UPDATE employee_profiles SET skills = array_append(skills, 'Kubernetes') WHERE employee_id = 1;
UPDATE projects SET budget_allocation = 60000 WHERE id = 1;
UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE employees SET status = 'probation' WHERE hire_date > '2023-01-01';
UPDATE project_tasks SET complexity_level = 'Medium' WHERE complexity_level = 'High' AND estimated_hours < 30;
UPDATE employees SET salary = salary * 1.05 WHERE salary < 90000;
UPDATE projects SET is_active = FALSE WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget = 120000 WHERE name = 'Human Resources';
UPDATE employees SET department_id = 2 WHERE email = 'bob@company.com';
UPDATE project_tasks SET is_completed = FALSE WHERE task_name = 'User Roles';
UPDATE employee_profiles SET emergency_contact = 'Jane Doe' WHERE employee_id = 2;
UPDATE projects SET title = 'Maintenance Project' WHERE id = 1 AND is_active = TRUE;
UPDATE departments SET location_code = 'HR-02' WHERE name = 'Human Resources';
UPDATE employees SET first_name = 'Robert' WHERE first_name = 'Bob';
UPDATE project_tasks SET description = 'Review permissions' WHERE task_name = 'User Roles';
UPDATE project_members SET assigned_at = CURRENT_TIMESTAMP WHERE project_id = 1;
UPDATE employee_profiles SET skills = array_remove(skills, 'Java') WHERE employee_id = 2;
UPDATE projects SET budget_allocation = budget_allocation + 5000 WHERE department_id = 1;
UPDATE departments SET budget = budget - 1000 WHERE name = 'Human Resources';
UPDATE employees SET status = 'active' WHERE status = 'probation' AND hire_date < '2023-01-01';
UPDATE project_tasks SET estimated_hours = 25 WHERE task_name = 'User Roles';
UPDATE employee_profiles SET biography = 'Junior dev with focus on quality' WHERE employee_id = 2;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE id = 1;
UPDATE departments SET name = 'HR & Operations' WHERE name = 'Human Resources';
UPDATE employees SET salary = salary + 2000 WHERE salary > 80000;
UPDATE project_tasks SET complexity_level = 'Low' WHERE estimated_hours < 10;
UPDATE employee_profiles SET years_of_experience = 4 WHERE employee_id = 2;
UPDATE projects SET priority = 2 WHERE id = 1;
UPDATE departments SET budget = 150000 WHERE name = 'HR & Operations';
UPDATE employees SET department_id = 1 WHERE email = 'bob@company.com';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'User Roles';
UPDATE employee_profiles SET emergency_contact = 'John Doe' WHERE employee_id = 1;
UPDATE projects SET is_active = TRUE WHERE title = 'Database Migration 2024';
UPDATE departments SET location_code = 'ENG-03' WHERE name = 'Engineering';
UPDATE employees SET last_name = 'Smith' WHERE email = 'alice@company.com';
UPDATE project_tasks SET description = 'Setup complete' WHERE task_name = 'User Roles';
UPDATE project_members SET role_name = 'Architect' WHERE employee_id = 1;
UPDATE employee_profiles SET skills = array_prepend('Linux', skills) WHERE employee_id = 1;
UPDATE projects SET budget_allocation = 65000 WHERE id = 1;
UPDATE departments SET budget = budget + 5000 WHERE name = 'Engineering';
UPDATE employees SET status = 'active' WHERE status = 'probation';
UPDATE project_tasks SET estimated_hours = 50 WHERE task_name = 'Schema Design';
UPDATE employee_profiles SET biography = 'Updated profile' WHERE employee_id = 1;
UPDATE projects SET end_date = NULL WHERE id = 1;
UPDATE departments SET name = 'IT Engineering' WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 1000 WHERE salary < 100000;
UPDATE project_tasks SET complexity_level = 'High' WHERE estimated_hours > 40;
UPDATE employee_profiles SET years_of_experience = 11 WHERE employee_id = 1;
UPDATE projects SET priority = 1 WHERE id = 1;
UPDATE departments SET budget = 200000 WHERE name = 'IT Engineering';
UPDATE employees SET department_id = 1 WHERE email = 'bob@company.com' AND department_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE is_completed = FALSE AND deadline < CURRENT_TIMESTAMP;
UPDATE employee_profiles SET emergency_contact = 'Parent' WHERE employee_id = 2;
UPDATE projects SET is_active = TRUE WHERE id = 1;
UPDATE departments SET location_code = 'IT-01' WHERE name = 'IT Engineering';
UPDATE employees SET first_name = 'Alice-Marie' WHERE first_name = 'Alice';
UPDATE project_tasks SET description = 'Migration finished' WHERE task_name = 'Schema Design';
UPDATE project_members SET role_name = 'Developer' WHERE employee_id = 2;
UPDATE employee_profiles SET skills = array_append(skills, 'Terraform') WHERE employee_id = 1;
UPDATE projects SET budget_allocation = 70000 WHERE id = 1;
UPDATE departments SET budget = budget - 5000 WHERE name = 'IT Engineering';
UPDATE employees SET status = 'active' WHERE status = 'active';
UPDATE project_tasks SET estimated_hours = 60 WHERE task_name = 'Schema Design';
UPDATE employee_profiles SET biography = 'Senior dev' WHERE employee_id = 1;
UPDATE projects SET end_date = NULL WHERE id = 1;
UPDATE departments SET name = 'IT Engineering' WHERE name = 'IT Engineering';
UPDATE employees SET salary = salary + 500 WHERE salary > 50000;
UPDATE project_tasks SET complexity_level = 'High' WHERE task_name = 'Schema Design';
UPDATE employee_profiles SET years_of_experience = 12 WHERE employee_id = 1;
UPDATE projects SET priority = 3 WHERE id = 1;
UPDATE departments SET budget = 195000 WHERE name = 'IT Engineering';
UPDATE employees SET department_id = 1 WHERE email = 'bob@company.com';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Schema Design';
UPDATE employee_profiles SET emergency_contact = 'Unknown' WHERE employee_id = 2;
UPDATE projects SET is_active = TRUE WHERE id = 1;
UPDATE departments SET location_code = 'IT-02' WHERE name = 'IT Engineering';
UPDATE employees SET first_name = 'Alice' WHERE first_name = 'Alice-Marie'