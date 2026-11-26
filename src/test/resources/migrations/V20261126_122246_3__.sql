DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporter_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 3,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_start DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporter_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_street TEXT;
ALTER TABLE employees ADD COLUMN address_zip VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);

INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Human Resources', 'Chicago', 1200000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Marketing', 'San Francisco', 3500000.00);

INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Johnson', 'alice.j@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'Brown', 'bob.b@corp.com');

INSERT INTO projects (project_code, project_name, start_date) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01');
INSERT INTO projects (project_code, project_name, start_date) VALUES ('PRJ-002', 'Mobile App', '2023-02-15');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Design Architecture', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup CI/CD', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'UI Prototyping', 1);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Pending server access.');

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_milestone_project ON project_milestones(project_id);
CREATE INDEX idx_dept_name ON departments(department_name);

ALTER TABLE employees ALTER COLUMN first_name SET STORAGE EXTENDED;
ALTER TABLE employees ALTER COLUMN last_name SET STORAGE EXTENDED;
ALTER TABLE projects ALTER COLUMN project_name SET STORAGE MAIN;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTERNAL;