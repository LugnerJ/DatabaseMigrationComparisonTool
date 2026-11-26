DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS db_read_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_amount NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO db_admin_user;

GRANT SELECT ON departments TO db_read_user;
GRANT SELECT ON employees TO db_read_user;
GRANT SELECT ON projects TO db_read_user;
GRANT SELECT ON tasks TO db_read_user;
GRANT SELECT ON task_comments TO db_read_user;
GRANT SELECT ON project_assignments TO db_read_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 'HR-002', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 'MKT-003', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 5, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 2, '2019-03-22', 4, 'HR Specialist');
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bob.j@example.com', 1, '2021-06-10', 3, 'Junior Engineer');

INSERT INTO projects VALUES (500, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 1, 50000.00);
INSERT INTO projects VALUES (501, 'Employee Portal', 102, '2023-02-01', '2023-08-01', 2, 25000.00);

INSERT INTO tasks VALUES (1001, 500, 101, 'Setup Kubernetes Cluster', 'In Progress', '2023-05-01 17:00:00', 40);
INSERT INTO tasks VALUES (1002, 500, 103, 'Configure CI/CD Pipeline', 'Pending', '2023-06-01 17:00:00', 20);

INSERT INTO task_comments VALUES (9001, 1001, 101, 'Initial cluster setup complete', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9002, 1001, 103, 'Reviewing node configurations', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (7001, 500, 101, 'Lead Architect', '2023-01-02');
INSERT INTO project_assignments VALUES (7002, 500, 103, 'DevOps Engineer', '2023-01-02');
INSERT INTO project_assignments VALUES (7003, 501, 102, 'Project Coordinator', '2023-02-02');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);

INSERT INTO departments (department_id, name, internal_code) VALUES (4, 'Sales', 'SLS-004');
INSERT INTO employees (employee_id, first_name, last_name, email, phone_number) VALUES (104, 'Alice', 'White', 'alice.w@example.com', '555-0101');
INSERT INTO projects (project_id, project_name, project_status) VALUES (502, 'Market Analysis', 'Active');
INSERT INTO tasks (task_id, task_description, priority_label) VALUES (1003, 'Perform customer survey', 'High');
INSERT INTO task_comments (comment_id, comment_body, is_public) VALUES (9003, 'Survey phase initiated', TRUE);
INSERT INTO project_assignments (assignment_id, role_name, allocation_percentage) VALUES (7004, 'Data Analyst', 100.00);

UPDATE departments SET internal_code = 'ENG-001' WHERE department_id = 1;
UPDATE employees SET phone_number = '555-0001' WHERE employee_id = 101;
UPDATE projects SET project_status = 'Completed' WHERE project_id = 500;
UPDATE tasks SET priority_label = 'Critical' WHERE task_id = 1001;
UPDATE task_comments SET is_public = TRUE WHERE comment_id = 9001;
UPDATE project_assignments SET allocation_percentage = 50.00 WHERE assignment_id = 7001;