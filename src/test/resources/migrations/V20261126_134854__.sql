DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    manager_id INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    salary_grade INT,
    access_level SMALLINT DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    priority_level INT DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    actual_hours INT,
    is_critical BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    changed_by INT REFERENCES employees(id),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    notes TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_milestone_proj ON project_milestones(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_history_task ON task_history(task_id);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(actual_hours) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_modified_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN milestone_id INT REFERENCES project_milestones(id);
INSERT INTO departments (name, code, budget, office_location) VALUES ('Engineering', 'ENG01', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Marketing', 'MKT01', 250000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 'Marketing Specialist');
INSERT INTO projects (title, department_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Setup Servers', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');