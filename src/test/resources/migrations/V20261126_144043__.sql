DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
INSERT INTO departments (department_code, department_name, location) VALUES ('ENG', 'Engineering', 'New York');
INSERT INTO departments (department_code, department_name, location) VALUES ('MKT', 'Marketing', 'London');
INSERT INTO departments (department_code, department_name, location) VALUES ('FIN', 'Finance', 'Tokyo');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 95000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 105000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', 85000.00, 'MKT');
INSERT INTO projects (project_id, project_name, start_date, budget, priority_level) VALUES (101, 'Cloud Migration', '2023-01-01', 500000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, budget, priority_level) VALUES (102, 'Brand Refresh', '2023-02-15', 150000.00, 2);
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 101, 2, 'Dev');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 102, 3, 'Manager');
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours) VALUES (1, 101, 'Setup Kubernetes', 'In Progress', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours) VALUES (2, 101, 'Migrate DB', 'Pending', 80);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours) VALUES (3, 102, 'Design Logos', 'Completed', 20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET NOT NULL;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_employee_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE departments ALTER COLUMN department_name TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE TEXT;
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(100);