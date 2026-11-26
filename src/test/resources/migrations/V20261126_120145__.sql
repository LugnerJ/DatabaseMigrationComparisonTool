DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO db_user_alpha;
GRANT developer_role TO db_user_beta;

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 250000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 2, 75000);

INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'in-progress', 5);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Legacy Cleanup', '2023-06-01', 'planned', 2);

INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Database Refactor', 'Refactor the core schema', 1, 40.5);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Api Documentation', 'Write swagger specs', 2, 20.0);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Ensure all constraints are handled.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Working on it now.');

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Senior Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100)[];
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reactions VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_comm_task ON task_comments(task_id);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_emp_last_name ON employees(last_name);
CREATE INDEX idx_assignments_emp ON project_assignments(emp_id);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_tasks_severity ON tasks(severity);
CREATE INDEX idx_employees_active ON employees(is_active);
CREATE INDEX idx_departments_budget ON departments(budget);
CREATE INDEX idx_projects_region ON projects(region);
CREATE INDEX idx_tasks_flagged ON tasks(is_flagged);
CREATE INDEX idx_task_comments_author ON task_comments(author_id);
CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE INDEX idx_project_assignments_proj ON project_assignments(project_id);
CREATE INDEX idx_employees_hire ON employees(hire_date);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_comments_created ON task_comments(created_at);
CREATE INDEX idx_dept_division ON departments(division);