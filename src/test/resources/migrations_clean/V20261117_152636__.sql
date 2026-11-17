DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    assignment_role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assignee_id INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON project_members TO auditor;
GRANT SELECT ON project_tasks TO auditor;
INSERT INTO departments (name, budget, manager_id) VALUES ('Engineering', 500000.00, 1);
INSERT INTO departments (name, budget, manager_id) VALUES ('Human Resources', 150000.00, 2);
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 75000, 'HR Manager');
INSERT INTO projects (project_code, title, description, start_date, department_id, status) VALUES ('P001', 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 1, 'in-progress');
INSERT INTO project_tasks (title, project_id, assignee_id, due_date, estimated_hours) VALUES ('Setup VPC', 1, 1, '2023-02-01 17:00:00', 40);
INSERT INTO project_tasks (title, project_id, assignee_id, due_date, estimated_hours) VALUES ('Database Migration', 1, 1, '2023-03-01 17:00:00', 80);
INSERT INTO project_tasks (title, project_id, assignee_id, due_date, estimated_hours) VALUES ('IAM Configuration', 1, 1, '2023-03-15 17:00:00', 20);
INSERT INTO project_tasks (title, project_id, assignee_id, due_date, estimated_hours) VALUES ('Load Balancing', 1, 1, '2023-04-01 17:00:00', 30);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, 80000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Diana', 'Prince', 'diana@company.com', 2, 85000, 'Recruiter');
INSERT INTO projects (project_code, title, description, start_date, department_id, status) VALUES ('P002', 'HR Portal', 'New employee portal', '2023-06-01', 2, 'planned');
INSERT INTO project_members (project_id, employee_id, assignment_role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, assignment_role) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, assignment_role) VALUES (2, 4, 'Coordinator');
UPDATE projects SET risk_level = 'Low' WHERE project_code = 'P001';
UPDATE projects SET risk_level = 'Medium' WHERE project_code = 'P002';
UPDATE departments SET cost_center_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET cost_center_code = 'HR-001' WHERE name = 'Human Resources'