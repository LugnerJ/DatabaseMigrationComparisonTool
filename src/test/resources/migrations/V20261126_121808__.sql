DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority SMALLINT
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT ON employee_performance TO hr_manager;
GRANT SELECT ON departments TO project_lead;
GRANT SELECT ON employees TO project_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-10', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2022-02-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2023-03-01', 75000);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated) VALUES ('Migration Alpha', 'Database cloud migration', '2024-01-01', '2024-06-01', 50000);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated) VALUES ('Q3 Campaign', 'Global marketing rollout', '2024-07-01', '2024-09-30', 75000);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Initial Schema Design', 1, '2024-02-01', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Data Validation', 2, '2024-03-01', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (2, 'Social Media Setup', 3, '2024-07-15', 1);
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (1, '2023-12-01', 9, 'Excellent leadership.');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (2, '2023-12-01', 8, 'Strong technical skills.');
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 'Lead Architect', 200);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 150);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (2, 3, 'Marketing Lead', 100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE employee_performance ALTER COLUMN score SET DEFAULT 5;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN feedback_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN follow_up_needed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN archival_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_group VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN promotion_recommendation BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN performance_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50)