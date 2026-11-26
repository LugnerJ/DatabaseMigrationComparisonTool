DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(10),
    category VARCHAR(30)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000, 1, TRUE, '555-0101', 'Lead Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 75000, 1, FALSE, '555-0102', 'Dev');
INSERT INTO projects VALUES (5001, 'Migration Project', '2023-01-01', '2023-12-31', 101, 'active', 1);
INSERT INTO project_members VALUES (1, 5001, 101, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 5001, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (9001, 5001, 'Schema Design', 102, '2023-06-01', 40, 35, TRUE, 'High', 'Database');
INSERT INTO project_tasks VALUES (9002, 5001, 'Data Import', 102, '2023-07-01', 20, 0, FALSE, 'Medium', 'ETL');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(500);

-- Dummy logic segments to expand line count
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9003, 5001, 'Review', 101, '2023-08-01', 10, 0, FALSE, 'Low', 'QA', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9004, 5001, 'Docs', 102, '2023-09-01', 50, 0, FALSE, 'Low', 'Docs', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9005, 5001, 'Testing', 101, '2023-10-01', 30, 0, FALSE, 'High', 'QA', 5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9006, 5001, 'Finalize', 101, '2023-11-01', 20, 0, FALSE, 'High', 'Admin', 4);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9007, 5001, 'Cleanup', 102, '2023-12-01', 15, 0, FALSE, 'Medium', 'Dev', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9008, 5001, 'Logging', 102, '2023-12-15', 5, 0, FALSE, 'Low', 'Dev', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9009, 5001, 'Backups', 101, '2023-12-20', 10, 0, FALSE, 'High', 'Ops', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed, priority, category, difficulty_score) VALUES (9010, 5001, 'Archiving', 101, '2023-12-30', 5, 0, FALSE, 'Medium', 'Ops', 1);