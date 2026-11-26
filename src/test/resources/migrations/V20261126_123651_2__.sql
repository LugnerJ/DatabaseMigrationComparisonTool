DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    priority VARCHAR(20)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', 1, '2020-01-01', TRUE, 85000, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, '2021-06-15', TRUE, 75000, 'Developer');
INSERT INTO projects VALUES (1, 'Database Migration', 'Migrate old data', '2023-01-01', '2023-12-31', 'InProgress', 101, 1);
INSERT INTO project_tasks VALUES (1001, 1, 102, 'Analyze Schema', '2023-02-01', FALSE, 20, 'High');

INSERT INTO departments VALUES (3, 'Finance', 'Building C', 300000, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 200000, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (5, 'Marketing', 'Building E', 150000, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob@company.com', 2, '2019-03-10', TRUE, 60000, 'HR Lead');
INSERT INTO employees VALUES (104, 'Alice', 'White', 'alice@company.com', 3, '2022-01-20', TRUE, 90000, 'CFO');
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'charlie@company.com', 4, '2021-11-05', TRUE, 55000, 'Sales Rep');
INSERT INTO projects VALUES (2, 'Server Setup', 'New cloud infra', '2023-05-01', '2023-08-01', 'Planned', 101, 2);
INSERT INTO projects VALUES (3, 'Employee Training', 'Internal workshop', '2023-09-01', '2023-10-01', 'Planned', 103, 3);
INSERT INTO project_tasks VALUES (1002, 2, 101, 'Network Config', '2023-06-01', FALSE, 40, 'Medium');
INSERT INTO project_tasks VALUES (1003, 3, 103, 'Scheduling', '2023-09-05', FALSE, 10, 'Low');

INSERT INTO departments VALUES (6, 'Operations', 'Building F', 400000, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (106, 'David', 'Blue', 'david@company.com', 6, '2020-07-22', TRUE, 70000, 'Ops Manager');
INSERT INTO projects VALUES (4, 'Client Portal', 'Web UI update', '2023-10-01', '2024-01-01', 'Planned', 102, 1);
INSERT INTO project_tasks VALUES (1004, 4, 102, 'Design Mockups', '2023-10-15', FALSE, 30, 'High');

INSERT INTO departments VALUES (7, 'Research', 'Building G', 600000, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (107, 'Eve', 'Black', 'eve@company.com', 7, '2021-02-14', TRUE, 95000, 'Lead Researcher');
INSERT INTO projects VALUES (5, 'AI Integration', 'ML engine', '2023-11-01', '2024-06-01', 'Planned', 107, 1);
INSERT INTO project_tasks VALUES (1005, 5, 107, 'Model Testing', '2023-11-20', FALSE, 100, 'High');

INSERT INTO departments VALUES (8, 'Support', 'Building H', 250000, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (108, 'Frank', 'Grey', 'frank@company.com', 8, '2022-04-12', TRUE, 50000, 'Support Lead');
INSERT INTO projects VALUES (6, 'Feedback loop', 'User survey', '2023-12-01', '2023-12-30', 'Planned', 108, 2);
INSERT INTO project_tasks VALUES (1006, 6, 108, 'Survey Design', '2023-12-05', FALSE, 15, 'Medium');

INSERT INTO departments VALUES (9, 'Legal', 'Building I', 350000, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (109, 'Grace', 'Yellow', 'grace@company.com', 9, '2018-09-01', TRUE, 110000, 'General Counsel');
INSERT INTO projects VALUES (7, 'Compliance Audit', 'Annual review', '2023-12-15', '2024-02-15', 'Planned', 109, 1);
INSERT INTO project_tasks VALUES (1007, 7, 109, 'File Review', '2024-01-01', FALSE, 60, 'High');

INSERT INTO departments VALUES (10, 'Security', 'Building J', 450000, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (110, 'Hank', 'Purple', 'hank@company.com', 10, '2020-05-20', TRUE, 90000, 'Security Head');
INSERT INTO projects VALUES (8, 'Security Audit', 'System scan', '2024-01-01', '2024-03-01', 'Planned', 110, 1);
INSERT INTO project_tasks VALUES (1008, 8, 110, 'Pentest', '2024-01-15', FALSE, 80, 'High');

ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;