DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER DEFAULT 0,
    difficulty_rating INTEGER DEFAULT 1,
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;

GRANT SELECT ON TABLE departments TO data_analyst_user;
GRANT SELECT ON TABLE employees TO data_analyst_user;
GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE tasks TO data_analyst_user;
GRANT SELECT ON TABLE task_comments TO data_analyst_user;
GRANT SELECT ON TABLE project_assignments TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN bonus_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'BLD-A', 500000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'BLD-B', 250000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Human Resources', 'BLD-C', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 'Strategist');
INSERT INTO projects (project_name, start_date, department_id, internal_code) VALUES ('Alpha migration', '2023-01-01', 1, 'PROJ-001');
INSERT INTO tasks (project_id, title, assigned_to, effort_hours) VALUES (1, 'Setup DB Schema', 1, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Migration script initialized.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Backend Lead');

COMMENT ON TABLE departments IS 'Stores organizational structure info';
COMMENT ON TABLE employees IS 'Contains all staff member records';
COMMENT ON TABLE projects IS 'Tracks all ongoing company initiatives';
COMMENT ON COLUMN employees.salary IS 'Current annual base salary in USD';
COMMENT ON COLUMN projects.status IS 'Current state of the project timeline';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_dept ON projects(department_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_dept_name ON departments(department_name);