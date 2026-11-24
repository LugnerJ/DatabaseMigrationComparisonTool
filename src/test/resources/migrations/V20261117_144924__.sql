DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    assigned_to INT REFERENCES employees(emp_id),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority INT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INT REFERENCES employees(emp_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 5000000, 'New York');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 2000000, 'San Francisco');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 1000000, 'Chicago');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Sales', 3000000, 'Austin');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Operations', 4000000, 'Denver');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 1, 'John', 'Doe', 'john@example.com', '2020-01-01', 90000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 1, 'Jane', 'Smith', 'jane@example.com', '2020-02-01', 95000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (3, 2, 'Alice', 'Brown', 'alice@example.com', '2021-03-01', 75000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (4, 3, 'Bob', 'White', 'bob@example.com', '2021-04-01', 65000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (5, 4, 'Charlie', 'Black', 'charlie@example.com', '2022-05-01', 80000);

INSERT INTO projects (proj_id, title, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (proj_id, title, start_date, end_date, status, priority) VALUES (2, 'Marketing Campaign', '2023-02-01', '2023-06-30', 'Completed', 2);
INSERT INTO projects (proj_id, title, start_date, end_date, status, priority) VALUES (3, 'Website Redesign', '2023-03-01', '2023-09-01', 'In Progress', 1);
INSERT INTO projects (proj_id, title, start_date, end_date, status, priority) VALUES (4, 'Internal Audit', '2023-04-01', '2023-07-01', 'Planned', 3);
INSERT INTO projects (proj_id, title, start_date, end_date, status, priority) VALUES (5, 'New Product Launch', '2023-05-01', '2023-11-01', 'In Progress', 2);

INSERT INTO tasks (task_id, proj_id, assigned_to, description, due_date, priority) VALUES (1, 1, 1, 'Analyze existing infra', '2023-02-01', 1);
INSERT INTO tasks (task_id, proj_id, assigned_to, description, due_date, priority) VALUES (2, 1, 2, 'Provision new instances', '2023-03-01', 1);
INSERT INTO tasks (task_id, proj_id, assigned_to, description, due_date, priority) VALUES (3, 2, 3, 'Draft social media plan', '2023-03-15', 2);
INSERT INTO tasks (task_id, proj_id, assigned_to, description, due_date, priority) VALUES (4, 3, 1, 'Design wireframes', '2023-04-01', 1);
INSERT INTO tasks (task_id, proj_id, assigned_to, description, due_date, priority) VALUES (5, 5, 5, 'Develop roadmap', '2023-06-01', 2);

INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (1, 1, 'Started analysis.', 1);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (2, 1, 'Looks good.', 2);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (3, 2, 'Ready to deploy.', 2);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (4, 3, 'Awaiting approval.', 3);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (5, 4, 'Drafts submitted.', 1);

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (1, 1, 1, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (2, 1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (3, 2, 3, 'Campaign Manager');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (4, 3, 1, 'Architect');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (5, 5, 5, 'Product Owner');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risks TEXT;
ALTER TABLE projects ADD COLUMN external_partners VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN steering_committee TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);