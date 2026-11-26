DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    location VARCHAR(200),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    total_budget NUMERIC(15, 2) DEFAULT 0.00,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1) DEFAULT 0.0,
    actual_hours NUMERIC(5, 1) DEFAULT 0.0,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 85000.00);
INSERT INTO departments (department_name, manager_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO projects (project_name, department_id, start_date, total_budget) VALUES ('Alpha Project', 1, '2023-01-01', 100000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Database Design', 2, '2023-12-31');

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.b@example.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'White', 'bob.w@example.com', 68000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Green', 'charlie.g@example.com', 71000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('David', 'Black', 'david.b@example.com', 73000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eva', 'Blue', 'eva.b@example.com', 77000.00);
INSERT INTO departments (department_name, manager_id, budget) VALUES ('Marketing', 3, 200000.00);
INSERT INTO departments (department_name, manager_id, budget) VALUES ('HR', 4, 150000.00);
INSERT INTO projects (project_name, department_id, start_date, total_budget) VALUES ('Beta Project', 2, '2023-02-01', 50000.00);
INSERT INTO projects (project_name, department_id, start_date, total_budget) VALUES ('Gamma Project', 3, '2023-03-01', 30000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (2, 'Campaign Setup', 5, '2023-11-30');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (3, 'Policy Review', 6, '2023-12-15');

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET status = 'in-progress' WHERE start_date <= CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE due_date < CURRENT_DATE AND is_completed = FALSE;
UPDATE departments SET budget = budget * 1.10 WHERE department_name = 'Engineering';

COMMIT;