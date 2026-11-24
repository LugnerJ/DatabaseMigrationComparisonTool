DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2500000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 1000000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (4, 'Finance', 'Building D', 3000000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 4000000.00, CURRENT_TIMESTAMP, NULL);

INSERT INTO employees VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, TRUE);
INSERT INTO employees VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000.00, TRUE);
INSERT INTO employees VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 75000.00, TRUE);
INSERT INTO employees VALUES (104, 3, 'David', 'Davis', 'david@company.com', '2022-09-01', 70000.00, TRUE);
INSERT INTO employees VALUES (105, 4, 'Eve', 'Evans', 'eve@company.com', '2018-11-20', 105000.00, TRUE);

INSERT INTO projects VALUES (1, 1, 'Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (2, 2, 'Q1 Marketing Campaign', '2023-02-01', '2023-05-01', 'Completed', 2);
INSERT INTO projects VALUES (3, 5, 'Server Maintenance', '2023-03-01', '2023-08-01', 'Planning', 3);

INSERT INTO project_tasks VALUES (1001, 1, 101, 'Schema Design', '2023-02-01', 40, 35, TRUE);
INSERT INTO project_tasks VALUES (1002, 1, 102, 'Data Extraction', '2023-03-01', 80, 70, FALSE);
INSERT INTO project_tasks VALUES (1003, 2, 103, 'Social Media Ads', '2023-04-01', 20, 20, TRUE);
INSERT INTO project_tasks VALUES (1004, 3, 105, 'Cloud Cost Analysis', '2023-06-01', 50, 0, FALSE);

ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN shift_type VARCHAR(20);

ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);

UPDATE employees SET manager_id = 101 WHERE emp_id = 102;
UPDATE employees SET clearance_level = 3 WHERE emp_id = 101;
UPDATE projects SET priority_score = 10 WHERE proj_id = 1;
UPDATE project_tasks SET complexity_rating = 5 WHERE task_id = 1001;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value TEXT
);

INSERT INTO system_config VALUES ('VERSION', '1.0.0');
INSERT INTO system_config VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_config VALUES ('DB_TIMEOUT', '300');
INSERT INTO system_config VALUES ('API_RETRIES', '3');
INSERT INTO system_config VALUES ('MAX_CONN', '100');

CREATE TABLE backup_records (
    backup_id SERIAL PRIMARY KEY,
    backup_date TIMESTAMP,
    storage_path VARCHAR(255),
    size_mb INT,
    status VARCHAR(20)
);

CREATE TABLE department_notes (
    note_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    note_content TEXT,
    author_id INT
);

INSERT INTO department_notes (dept_id, note_content, author_id) VALUES (1, 'Planning Q4 infrastructure upgrade', 101);
INSERT INTO department_notes (dept_id, note_content, author_id) VALUES (2, 'Reviewing annual brand identity', 103);
INSERT INTO department_notes (dept_id, note_content, author_id) VALUES (4, 'Finalizing Q3 financial reports', 105);

CREATE TABLE resource_allocations (
    alloc_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    proj_id INT REFERENCES projects(proj_id),
    allocation_pct INT
);

INSERT INTO resource_allocations (emp_id, proj_id, allocation_pct) VALUES (101, 1, 50);
INSERT INTO resource_allocations (emp_id, proj_id, allocation_pct) VALUES (102, 1, 50);
INSERT INTO resource_allocations (emp_id, proj_id, allocation_pct) VALUES (103, 2, 100);

CREATE TABLE skill_registry (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100),
    skill_category VARCHAR(50)
);

INSERT INTO skill_registry (skill_name, skill_category) VALUES ('PostgreSQL', 'Database');
INSERT INTO skill_registry (skill_name, skill_category) VALUES ('Python', 'Programming');
INSERT INTO skill_registry (skill_name, skill_category) VALUES ('React', 'Frontend');
INSERT INTO skill_registry (skill_name, skill_category) VALUES ('AWS', 'Infrastructure');
INSERT INTO skill_registry (skill_name, skill_category) VALUES ('Kubernetes', 'DevOps');

CREATE TABLE employee_skills (
    emp_id INT REFERENCES employees(emp_id),
    skill_id INT REFERENCES skill_registry(skill_id),
    proficiency_level INT
);

INSERT INTO employee_skills VALUES (101, 1, 5);
INSERT INTO employee_skills VALUES (101, 2, 4);
INSERT INTO employee_skills VALUES (102, 1, 4);
INSERT INTO employee_skills VALUES (102, 4, 3);

CREATE TABLE department_metrics (
    metric_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    metric_type VARCHAR(50),
    value NUMERIC(15, 2),
    record_date DATE
);

INSERT INTO department_metrics (dept_id, metric_type, value, record_date) VALUES (1, 'Efficiency', 98.5, '2023-10-01');
INSERT INTO department_metrics (dept_id, metric_type, value, record_date) VALUES (2, 'Conversion', 4.2, '2023-10-01');