DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_resources;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_assignments (
    id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated NUMERIC(10, 2)
);

CREATE TABLE project_resources (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    resource_name VARCHAR(255),
    quantity INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT worker_role TO worker_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_resources TO manager_role;

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON employees TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT, UPDATE ON project_tasks TO worker_role;
GRANT SELECT ON project_members TO worker_role;
GRANT SELECT, UPDATE ON project_assignments TO worker_role;
GRANT SELECT ON project_resources TO worker_role;

INSERT INTO departments (id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO departments (id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments (id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building A');
INSERT INTO departments (id, name, budget, location) VALUES (5, 'Research', 750000.00, 'Building D');
INSERT INTO departments (id, name, budget, location) VALUES (6, 'Operations', 400000.00, 'Building B');
INSERT INTO departments (id, name, budget, location) VALUES (7, 'Legal', 150000.00, 'Building C');
INSERT INTO departments (id, name, budget, location) VALUES (8, 'Finance', 250000.00, 'Building D');
INSERT INTO departments (id, name, budget, location) VALUES (9, 'IT', 600000.00, 'Building A');
INSERT INTO departments (id, name, budget, location) VALUES (10, 'Design', 200000.00, 'Building B');

INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 75000.00, 1);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2020-02-01', 80000.00, 1);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com', '2021-03-01', 65000.00, 2);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (4, 'Bob', 'White', 'bob.white@example.com', '2021-04-01', 70000.00, 2);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (5, 'Charlie', 'Davis', 'charlie.davis@example.com', '2022-05-01', 90000.00, 5);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (6, 'David', 'Evans', 'david.evans@example.com', '2022-06-01', 60000.00, 4);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (7, 'Eve', 'Foster', 'eve.foster@example.com', '2023-07-01', 55000.00, 3);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (8, 'Frank', 'Green', 'frank.green@example.com', '2023-08-01', 72000.00, 9);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (9, 'Grace', 'Harris', 'grace.harris@example.com', '2023-09-01', 85000.00, 5);
INSERT INTO employees (id, first_name, last_name, email, hire_date, salary, department_id) VALUES (10, 'Henry', 'Irving', 'henry.irving@example.com', '2024-01-01', 68000.00, 10);

INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (1, 'Database Migration', '2024-01-01', '2024-06-01', 'Active', 1);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (2, 'New Website', '2024-02-01', '2024-08-01', 'Planning', 2);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (3, 'AI Research', '2024-03-01', '2025-03-01', 'Active', 5);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (4, 'Sales Campaign', '2024-04-01', '2024-10-01', 'Active', 4);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (5, 'Employee Portal', '2024-05-01', '2024-11-01', 'Active', 9);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (6, 'Brand Refresh', '2024-06-01', '2024-12-01', 'Planning', 10);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (7, 'Recruitment Drive', '2024-07-01', '2025-01-01', 'Active', 3);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (8, 'Inventory Management', '2024-08-01', '2025-02-01', 'Active', 6);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (9, 'Security Audit', '2024-09-01', '2025-03-01', 'Active', 9);
INSERT INTO projects (id, title, start_date, end_date, status, department_id) VALUES (10, 'Legal Compliance', '2024-10-01', '2025-04-01', 'Active', 7);

INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (1, 1, 'Analyze Schema', 'Review current db', 1, '2024-02-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (2, 1, 'Draft Migration', 'Prepare new structure', 2, '2024-03-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (3, 2, 'Design UI', 'Sketch layouts', 1, '2024-04-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (4, 3, 'Model Training', 'Train neural net', 1, '2024-05-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (5, 4, 'Ad Planning', 'Select platforms', 2, '2024-06-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (6, 5, 'Backend Dev', 'API integration', 1, '2024-07-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (7, 6, 'Logo Design', 'Update colors', 2, '2024-08-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (8, 7, 'Job Fair', 'Plan venue', 1, '2024-09-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (9, 8, 'RFID Setup', 'Install tags', 2, '2024-10-01');
INSERT INTO project_tasks (id, project_id, title, description, priority, due_date) VALUES (10, 9, 'Firewall Test', 'Network scan', 1, '2024-11-01');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 6, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 8, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (6, 10, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (7, 7, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (8, 9, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (9, 8, 'Lead');

INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (1, 1, 1, 40.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (2, 2, 2, 80.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (3, 3, 3, 20.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (4, 4, 5, 120.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (5, 5, 6, 30.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (6, 6, 8, 60.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (7, 7, 10, 50.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (8, 8, 7, 40.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (9, 9, 9, 70.0);
INSERT INTO project_assignments (id, task_id, employee_id, hours_allocated) VALUES (10, 10, 8, 30.0);

INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (1, 1, 'Server', 2);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (2, 2, 'Workstation', 5);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (3, 3, 'GPU', 10);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (4, 4, 'Marketing Budget', 1);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (5, 5, 'License', 100);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (6, 6, 'Software', 1);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (7, 7, 'Venue', 1);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (8, 8, 'RFID Scanner', 20);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (9, 9, 'Security Suite', 1);
INSERT INTO project_resources (id, project_id, resource_name, quantity) VALUES (10, 10, 'Legal Manual', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN deliverables TEXT;
ALTER TABLE projects ADD COLUMN constraints TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN lead_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN last_status_update TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN cost_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN work_effort_units VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN daily_allocation_limit NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_resources ADD COLUMN acquisition_date DATE;
ALTER TABLE project_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE project_resources ADD COLUMN maintenance_cycle_days INTEGER;
ALTER TABLE project_resources ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE project_resources ADD COLUMN availability_status VARCHAR(20);
ALTER TABLE project_resources ADD COLUMN storage_location VARCHAR(100);
ALTER TABLE project_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE project_resources ADD COLUMN purchase_price NUMERIC(15, 2);
ALTER TABLE project_resources ADD COLUMN manual_link VARCHAR(255);
ALTER TABLE project_resources ADD COLUMN inspection_due_date DATE;
COMMIT;