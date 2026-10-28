DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE task_comments TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', CURRENT_TIMESTAMP, 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'MKT', CURRENT_TIMESTAMP, 250000.00);
INSERT INTO departments VALUES (3, 'Human Resources', 'HR', CURRENT_TIMESTAMP, 100000.00);
INSERT INTO departments VALUES (4, 'Sales', 'SLS', CURRENT_TIMESTAMP, 300000.00);
INSERT INTO departments VALUES (5, 'Finance', 'FIN', CURRENT_TIMESTAMP, 200000.00);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', TRUE);
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', 2, '2019-07-10', TRUE);
INSERT INTO employees VALUES (104, 'Alice', 'White', 'alice.white@corp.com', 4, '2022-11-05', TRUE);
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', 3, '2018-05-30', TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1, 'ACTIVE');
INSERT INTO projects VALUES (2, 'Market Expansion', '2023-02-01', '2024-02-01', 103, 2, 'PLANNING');
INSERT INTO projects VALUES (3, 'Internal Portal', '2023-06-01', '2023-09-01', 102, 3, 'ACTIVE');

INSERT INTO project_tasks VALUES (1, 1, 'Setup VPC', 'Configure network infrastructure', '2023-02-01 12:00:00', 101);
INSERT INTO project_tasks VALUES (2, 1, 'Migrate Database', 'Move data to RDS', '2023-03-01 12:00:00', 102);
INSERT INTO project_tasks VALUES (3, 2, 'Social Media Campaign', 'Develop content calendar', '2023-04-01 09:00:00', 103);
INSERT INTO project_tasks VALUES (4, 3, 'UI Design', 'Create dashboard wireframes', '2023-07-01 17:00:00', 102);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;