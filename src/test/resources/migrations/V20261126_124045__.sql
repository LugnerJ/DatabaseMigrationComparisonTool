DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_name VARCHAR(150) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Operations', 'Building E', 400000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building F', 350000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('IT Support', 'Building G', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 6);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Bob', 'Wilson', 'bob.w@corp.com', 3, 3);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Eve', 'Miller', 'eve.m@corp.com', 4, 7);

INSERT INTO projects (project_code, title, status) VALUES ('PRJ-001', 'Database Migration', 'In Progress');
INSERT INTO projects (project_code, title, status) VALUES ('PRJ-002', 'UI Refactor', 'Planned');
INSERT INTO projects (project_code, title, status) VALUES ('PRJ-003', 'Security Audit', 'Completed');

INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Setup Schema', 1);
INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Migration Scripting', 1);
INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (2, 3, 'Design Mockups', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN department_head_id INT REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE projects ADD COLUMN owner_department INT REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_req BOOLEAN DEFAULT FALSE;