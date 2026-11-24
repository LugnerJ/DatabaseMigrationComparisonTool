DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_completed BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_achieved BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Operations', 'Building B', 450000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 3);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('David', 'Davis', 'david@company.com', 3, 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Eve', 'Wilson', 'eve@company.com', 5, 5);

INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('Migration Alpha', '2023-01-01', 1, 'MIG-001');
INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('Cloud Shift', '2023-03-15', 1, 'CLD-002');
INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('New Hire Portal', '2023-06-01', 2, 'NHP-003');
INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('Brand Refresh', '2023-07-20', 3, 'BRD-004');
INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('Audit Prep', '2023-08-10', 4, 'ADP-005');

INSERT INTO tasks (project_id, task_title, priority_level, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 1, 40);
INSERT INTO tasks (project_id, task_title, priority_level, assigned_to, estimated_hours) VALUES (1, 'Data Cleanup', 2, 2, 20);
INSERT INTO tasks (project_id, task_title, priority_level, assigned_to, estimated_hours) VALUES (2, 'API Integration', 1, 1, 80);
INSERT INTO tasks (project_id, task_title, priority_level, assigned_to, estimated_hours) VALUES (3, 'UI Mockups', 2, 3, 30);
INSERT INTO tasks (project_id, task_title, priority_level, assigned_to, estimated_hours) VALUES (5, 'Financial Reporting', 1, 4, 60);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Junior Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Recruiter');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 4, 'Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE projects ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;