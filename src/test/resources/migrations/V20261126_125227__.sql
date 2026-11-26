DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assignment_date DATE DEFAULT CURRENT_DATE
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 150000, 'Building B', 'HR-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 200000, 'Building C', 'MKT-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000, 'Building D', 'SAL-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Operations', 400000, 'Building E', 'OPS-001');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000, '2020-01-15', '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000, '2019-03-22', '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 70000, '2021-06-10', '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Bob', 'Wilson', 'bob.wilson@example.com', 3, 65000, '2022-09-01', '555-0104');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 4, 80000, '2018-11-12', '555-0105');
INSERT INTO projects (project_name, start_date, end_date, status, owner_id, priority_level, client_name) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'In Progress', 1, 1, 'Global Corp');
INSERT INTO projects (project_name, start_date, end_date, status, owner_id, priority_level, client_name) VALUES ('Beta', '2023-02-01', '2023-08-01', 'Planning', 2, 2, 'Tech Solutions');
INSERT INTO projects (project_name, start_date, end_date, status, owner_id, priority_level, client_name) VALUES ('Gamma', '2023-03-01', '2024-03-01', 'In Progress', 5, 3, 'Retail Hub');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, difficulty_score) VALUES (1, 'Design database schema', 1, '2023-04-01', FALSE, 40, 5);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, difficulty_score) VALUES (1, 'Setup CI/CD', 2, '2023-05-01', FALSE, 20, 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, difficulty_score) VALUES (2, 'Draft UI mockups', 3, '2023-06-01', FALSE, 60, 4);
INSERT INTO task_comments (task_id, author_id, comment_body, is_public) VALUES (1, 1, 'Schema looks solid.', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_body, is_public) VALUES (1, 2, 'Make sure to add indices.', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_body, is_public) VALUES (2, 2, 'Jenkins setup is ready.', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date, is_lead) VALUES (1, 1, 'Lead Developer', '2023-01-01', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date, is_lead) VALUES (1, 2, 'DevOps Engineer', '2023-01-05', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date, is_lead) VALUES (2, 3, 'UX Designer', '2023-02-05', TRUE);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reference_link TEXT;
ALTER TABLE project_assignments ADD COLUMN sub_team VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);