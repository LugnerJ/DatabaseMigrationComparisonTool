DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    head_of_department VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority INTEGER
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    complexity_level INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(100),
    assigned_on DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT ON tasks TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON departments TO junior_dev;
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Marketing', 'MKT', 'Bob Jones', 250000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Sales', 'SLS', 'Charlie Brown', 300000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Human Resources', 'HR', 'Diana Prince', 150000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Research', 'RND', 'Edward Nigma', 750000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 98000, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Sam', 'Wilson', 'swilson@corp.com', 2, 85000, '2021-05-10');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Peter', 'Parker', 'pparker@corp.com', 5, 110000, '2018-11-02');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Wanda', 'Maximoff', 'wmaximoff@corp.com', 5, 120000, '2017-08-30');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, priority) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2023-01-01', '2023-12-31', 50000, 1);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, priority) VALUES ('Data Analytics', 'Deep dive into market trends', '2023-06-01', '2024-06-01', 75000, 2);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, priority) VALUES ('Web Redesign', 'Update company portal', '2023-02-15', '2023-08-15', 30000, 3);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, priority) VALUES ('New Product Launch', 'Launch X-200', '2023-09-01', '2024-03-01', 100000, 1);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, priority) VALUES ('Employee Survey', 'Annual satisfaction review', '2023-10-01', '2023-11-01', 5000, 5);
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Initial Analysis', '2023-03-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Migration Start', '2023-06-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (2, 'Data Collection', '2023-09-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (4, 'Prototype Done', '2023-12-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (5, 'Survey Distribution', '2023-10-05');
INSERT INTO tasks (project_id, assigned_to, title, complexity_level, status) VALUES (1, 1, 'Architecture Review', 5, 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, complexity_level, status) VALUES (1, 2, 'IAM Configuration', 4, 'Done');
INSERT INTO tasks (project_id, assigned_to, title, complexity_level, status) VALUES (2, 3, 'Data Cleaning', 3, 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, complexity_level, status) VALUES (4, 4, 'Product Spec', 5, 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, complexity_level, status) VALUES (5, 5, 'Form Creation', 2, 'Done');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Looks good so far.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Great work on IAM.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Cleaning is taking longer than expected.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 4, 'Specs are finalized.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (5, 5, 'Survey is ready for deployment.');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Cloud Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Marketing Analyst');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 4, 'Researcher');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (5, 4, 'Research Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN manages_budget BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_amount NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);