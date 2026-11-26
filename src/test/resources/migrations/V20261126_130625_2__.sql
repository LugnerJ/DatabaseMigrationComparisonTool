DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    hours_allocated INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, UPDATE(status) ON employee_tasks TO junior_developer;
INSERT INTO departments (name, office_location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Design', 'Building B', 1002);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-15', 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2023-03-20', 3);
INSERT INTO projects (title, start_date, estimated_end_date, priority_level) VALUES ('Alpha System', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (title, start_date, estimated_end_date, priority_level) VALUES ('Beta UI', '2024-02-01', '2024-06-30', 2);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (1, 'Requirement Analysis', '2024-02-15', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (1, 'Database Schema', '2024-03-01', FALSE);
INSERT INTO employee_tasks (employee_id, task_description, hours_allocated, status) VALUES (1, 'Architecting Database', 40, 'IN_PROGRESS');
INSERT INTO employee_tasks (employee_id, task_description, hours_allocated, status) VALUES (2, 'Frontend Mockups', 20, 'PENDING');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'UI Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN budget_estimate INTEGER;
ALTER TABLE employee_tasks ADD COLUMN complexity_factor DECIMAL(5,2);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN total_budget INTEGER;
ALTER TABLE project_milestones ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_room VARCHAR(50)