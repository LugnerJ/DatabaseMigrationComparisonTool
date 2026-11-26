DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20),
    due_date TIMESTAMP,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    is_milestone BOOLEAN
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 95000, 1, 'Manager');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', '2021-06-10', 60000, 2, 'Coordinator');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 102);
INSERT INTO projects VALUES (5002, 'Web Portal', '2023-05-01', '2023-11-30', 75000, 102);

INSERT INTO project_members VALUES (1, 5001, 101, 'Developer', '2023-01-10');
INSERT INTO project_members VALUES (2, 5002, 103, 'Designer', '2023-05-15');

INSERT INTO project_tasks VALUES (9001, 5001, 'Setup infrastructure', 101, 'IN_PROGRESS', '2023-06-01 17:00:00', 1, 40, 20, 50, TRUE);
INSERT INTO project_tasks VALUES (9002, 5001, 'Database optimization', 101, 'NOT_STARTED', '2023-07-01 17:00:00', 2, 20, 0, 0, FALSE);
INSERT INTO project_tasks VALUES (9003, 5002, 'Logo design', 103, 'COMPLETED', '2023-05-20 17:00:00', 3, 10, 12, 100, TRUE);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE departments SET internal_code = 'ENG-01', department_head_id = 102 WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01', department_head_id = 103 WHERE department_id = 2;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE project_tasks ALTER COLUMN is_milestone SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN budget_allocation SET DEFAULT 0;

INSERT INTO departments (department_id, department_name, office_location, budget, internal_code, department_head_id) 
VALUES (3, 'Sales', 'Building C', 150000.00, 'SLS-01', 101);

UPDATE project_tasks SET status = 'COMPLETED', completion_percentage = 100 WHERE status = 'IN_PROGRESS' AND actual_hours > estimated_hours;

COMMIT;