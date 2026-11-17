DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    hire_date DATE,
    role_type VARCHAR(50),
    job_level INT,
    is_manager BOOLEAN DEFAULT FALSE,
    office_floor INT,
    contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget INT,
    manager_id INT REFERENCES employees(emp_id),
    priority_score INT,
    is_public BOOLEAN,
    description TEXT,
    category VARCHAR(100),
    phase VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    assigned_role VARCHAR(100),
    join_date DATE,
    weekly_hours INT,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_days INT,
    actual_days INT,
    notes TEXT,
    severity_level INT,
    tag_list TEXT,
    dependency_task_id INT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 'HR-002', TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 90000, '2020-01-01', 'Developer', 3, FALSE, 2, '555-0101');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 110000, '2019-05-15', 'Manager', 4, TRUE, 2, '555-0102');
INSERT INTO projects VALUES (500, 'Migration', '2023-01-01', '2024-01-01', 'Active', 50000, 102, 10, TRUE, 'Database migration project', 'Infrastructure', 'Planning');
INSERT INTO project_members VALUES (1, 500, 101, 'Lead Dev', '2023-01-10', 40, TRUE, 'Full');
INSERT INTO project_tasks VALUES (1000, 500, 101, 'Cleanup', '2023-12-01', FALSE, 5, 2, 'Clean up old records', 1, 'refactor', NULL);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE project_members ADD COLUMN reporting_line_id INT;

INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'Sales', 'Building C');
INSERT INTO employees (emp_id, first_name, last_name, email) VALUES (201, 'Charlie', 'Brown', 'charlie@company.com');
INSERT INTO projects (project_id, project_name) VALUES (501, 'Q4 Expansion');
INSERT INTO project_tasks (task_id, task_name) VALUES (1001, 'Define Goals');

UPDATE employees SET salary = salary + 5000 WHERE role_type = 'Developer';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE task_name LIKE '%Cleanup%';
UPDATE departments SET is_active = FALSE WHERE dept_name = 'Legacy';
UPDATE project_members SET access_level = 'Admin' WHERE is_lead = TRUE;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN assigned_role SET DEFAULT 'Contributor';

COMMENT ON TABLE departments IS 'Department hierarchy';
COMMENT ON TABLE employees IS 'Corporate personnel roster';
COMMENT ON TABLE projects IS 'Internal and external projects';
COMMENT ON TABLE project_members IS 'Team mapping';
COMMENT ON TABLE project_tasks IS 'Task assignment ledger';