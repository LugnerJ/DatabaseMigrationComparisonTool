DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    joined_at DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_members TO developer_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Chicago', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00, '2021-03-22');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, 75000.00, '2022-05-10');

INSERT INTO projects (project_id, project_name, description, start_date, status, manager_id) VALUES (5001, 'Database Migration', 'Migrate to PostgreSQL 16', '2023-01-01', 'In Progress', 101);
INSERT INTO projects (project_id, project_name, description, start_date, status, manager_id) VALUES (5002, 'Website Redesign', 'Update UI components', '2023-02-15', 'Planned', 101);

INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1, 5001, 'Setup Schema', 1, 20);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (2, 5001, 'Data Import', 2, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (3, 5002, 'Wireframes', 1, 30);

INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (1, 5001, 102, 'Lead Developer', '2023-01-02');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (2, 5002, 103, 'Designer', '2023-02-16');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN assigned_hours INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN review_date DATE;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN tag_label VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skills_required TEXT;
ALTER TABLE departments ADD COLUMN primary_system VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN audit_date DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN emergency_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);