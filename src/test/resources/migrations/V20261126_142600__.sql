DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 300000.00);

INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2);

INSERT INTO projects (project_name, status, manager_id) VALUES ('Alpha', 'In Progress', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Beta', 'Planning', 1);

INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (1, 2, 'Setup database', 1);
INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (1, 2, 'Configure server', 2);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for resources', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Sales', 'Austin', 200000.00, 'SLS-001');
INSERT INTO employees (first_name, last_name, email, dept_id, phone_number) VALUES ('Bob', 'Brown', 'bob.b@example.com', 3, '555-0101');
INSERT INTO projects (project_name, status, manager_id, priority_level) VALUES ('Gamma', 'Pending', 1, 3);
INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours) VALUES (2, 2, 'Design UI', 1, 40);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (1, 'Updated requirement', 1, 'Public');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 2, 'Frontend Dev', 50);

ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;

INSERT INTO departments (dept_name, location, budget, internal_code, department_head) VALUES ('Operations', 'Seattle', 450000.00, 'OPS-001', 'Sarah Connor');
INSERT INTO employees (first_name, last_name, email, dept_id, phone_number, skill_set) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 1, '555-0202', 'Java, SQL, React');
INSERT INTO projects (project_name, status, manager_id, priority_level, budget_estimate) VALUES ('Delta', 'Active', 1, 1, 75000.00);
INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours, created_by_id) VALUES (1, 2, 'Testing', 3, 20, 1);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level, attachment_url) VALUES (1, 'Bug found', 2, 'Private', 'https://docs.example.com/bug.pdf');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, is_primary) VALUES (1, 2, 'QA', 25, TRUE);

ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (dept_name, location, budget, internal_code, department_head, office_building) VALUES ('IT', 'Austin', 1000000.00, 'IT-001', 'Alice Vance', 'Building A');
INSERT INTO employees (first_name, last_name, email, dept_id, phone_number, skill_set, emergency_contact) VALUES ('Dana', 'White', 'dana.w@example.com', 1, '555-0303', 'Python', 'John White');
INSERT INTO projects (project_name, status, manager_id, priority_level, budget_estimate, external_reference_id) VALUES ('Epsilon', 'On Hold', 1, 5, 10000.00, 'REF-999');
INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours, created_by_id, dependencies) VALUES (1, 2, 'Deploy', 1, 5, 1, 'Setup database');
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level, attachment_url, reaction_count) VALUES (1, 'Looks good', 1, 'Public', NULL, 5);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, is_primary, end_date) VALUES (1, 2, 'Consultant', 10, FALSE, '2025-12-31');