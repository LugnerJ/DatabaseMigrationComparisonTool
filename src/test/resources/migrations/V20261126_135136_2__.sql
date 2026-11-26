DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    description TEXT,
    manager_id INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    tags VARCHAR(255),
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    assigned_since DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 95000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 85000.00, 1, 'Junior Developer');
INSERT INTO projects (project_id, project_name, status, priority, dept_id, manager_id) VALUES (5001, 'Cloud Migration', 'Active', 1, 1, 101);
INSERT INTO tasks (task_id, project_id, task_title, assigned_to, complexity_level) VALUES (9001, 5001, 'Setup VPC', 102, 5);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (7001, 9001, 101, 'Please ensure security groups are restricted.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (1, 5001, 102, 'Backend Dev', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget, region) VALUES (3, 'HR', 'Remote', 100000.00, 'Global');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title, middle_name) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 75000.00, 3, 'HR Manager', 'May');
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 101;
UPDATE projects SET budget_code = 'PROJ-001' WHERE project_id = 5001;
UPDATE tasks SET archived_status = FALSE WHERE task_id = 9001;
UPDATE departments SET manager_id = 103 WHERE dept_id = 3;
UPDATE project_assignments SET performance_rating = 5 WHERE assignment_id = 1;

COMMIT;