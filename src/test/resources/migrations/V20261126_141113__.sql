DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_description TEXT,
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_emp FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    comment_text TEXT,
    commenter_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES tasks(task_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(200),
    assigned_date DATE,
    CONSTRAINT fk_assignment_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignment_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'NYC', 500000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Sales', 'LA', 300000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2022-01-15', 90000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2022-02-20', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, estimated_hours, due_date) VALUES (1, 1, 101, 'Setup environment', 40, '2023-02-01');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, estimated_hours, due_date) VALUES (2, 1, 102, 'Database schema design', 80, '2023-03-01');
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_name) VALUES (1, 1, 'Environment ready', 'Alice Smith');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (1, 1, 101, 'Lead Engineer', '2023-01-02');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
INSERT INTO departments (department_id, department_name, location_code, budget, internal_code, head_of_department) VALUES (3, 'Human Resources', 'CHI', 150000, 'HR_01', 'John Doe');
INSERT INTO departments (department_id, department_name, location_code, budget, internal_code, head_of_department) VALUES (4, 'Marketing', 'DAL', 200000, 'MKT_01', 'Jane Roe');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2023-05-10', 70000, 'Ray', '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, phone_number) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2023-06-15', 75000, 'Marie', '555-0102');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status, sponsor_name, budget_estimate) VALUES (2, 'Brand Launch', '2023-07-01', '2023-09-01', 2, 'Planning', 'Marketing Lead', 50000);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, estimated_hours, due_date, severity_score) VALUES (3, 2, 104, 'Design graphics', 30, '2023-07-15', 5);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, estimated_hours, due_date, severity_score) VALUES (4, 2, 104, 'Draft copy', 20, '2023-07-20', 3);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_name, is_flagged) VALUES (2, 3, 'Need high resolution assets', 'Diana Prince', FALSE);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_name, is_flagged) VALUES (3, 4, 'Copy is ready for review', 'Diana Prince', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date, efficiency_rating) VALUES (2, 2, 104, 'Creative Director', '2023-07-01', 9);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date, efficiency_rating) VALUES (3, 2, 103, 'Coordinator', '2023-07-01', 8)