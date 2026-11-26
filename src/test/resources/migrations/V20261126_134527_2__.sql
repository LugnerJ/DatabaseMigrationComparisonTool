DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    lead_emp_id INT REFERENCES employees(emp_id),
    status VARCHAR(50),
    description TEXT,
    priority_level INT,
    risk_factor FLOAT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT,
    milestone_id INT,
    complexity_score INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice');
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP, 'Bob');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@example.com', '2020-01-01', 80000.00, 1, TRUE, 'Lead Engineer', '555-0101', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@example.com', '2021-05-15', 75000.00, 1, TRUE, 'Senior Developer', '555-0102', 'John Smith');
INSERT INTO employees VALUES (103, 'Mike', 'Brown', 'mike@example.com', '2022-03-10', 60000.00, 2, TRUE, 'UI Designer', '555-0103', 'Sarah Brown');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 101, 'In Progress', 'Migrating legacy servers to AWS', 1, 0.25);
INSERT INTO projects VALUES (2, 'Web Redesign', '2023-06-01', '2024-06-01', 50000.00, 103, 'Planned', 'Updating corporate site', 2, 0.10);

INSERT INTO project_tasks VALUES (1, 1, 102, 'Setup VPC', '2023-02-01', FALSE, 40, 0, 'No issues', 1, 5);
INSERT INTO project_tasks VALUES (2, 1, 102, 'Configure IAM', '2023-02-15', FALSE, 20, 0, 'Pending review', 1, 3);
INSERT INTO project_tasks VALUES (3, 2, 103, 'Create Mockups', '2023-07-01', FALSE, 60, 0, 'Waiting for content', 2, 8);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE emp_id = 101;
UPDATE projects SET version_number = 2 WHERE project_id = 1;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 1;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id = 2;
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 3;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, is_active, job_title, phone_number, emergency_contact) 
VALUES (104, 'Charlie', 'Davis', 'charlie@example.com', '2023-09-01', 70000.00, 1, TRUE, 'DevOps', '555-0104', 'Eve Davis');

UPDATE departments SET budget = budget + 50000.00 WHERE dept_id = 1;

DELETE FROM project_tasks WHERE task_id = 3;

ALTER TABLE projects RENAME COLUMN budget_allocated TO total_budget;
ALTER TABLE departments RENAME COLUMN office_location TO location;

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completed, estimated_hours, actual_hours, notes, milestone_id, complexity_score, priority_label)
VALUES (4, 1, 104, 'Setup CI/CD', '2023-10-01', FALSE, 30, 0, 'Working on pipeline', 1, 7, 'HIGH');

UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(30);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, is_active, job_title, phone_number, emergency_contact) 
VALUES (105, 'Frank', 'Miller', 'frank@example.com', '2023-11-01', 65000.00, 2, TRUE, 'Designer', '555-0105', 'Grace Miller');

UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;

ALTER TABLE departments ALTER COLUMN manager_name SET DATA TYPE VARCHAR(500);

UPDATE projects SET total_budget = 120000.00 WHERE project_id = 1;

COMMIT;