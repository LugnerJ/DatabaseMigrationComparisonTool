DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments, employees, projects, project_milestones, project_tasks, task_comments, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 90000, TRUE);
INSERT INTO employees VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-02', 70000, TRUE);
INSERT INTO projects VALUES (1, 1, 'Migration Project', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO project_milestones VALUES (1, 1, 'Database Schema', '2023-06-01', TRUE);
INSERT INTO project_milestones VALUES (2, 1, 'API Integration', '2023-12-01', FALSE);
INSERT INTO project_tasks VALUES (501, 1, 'Define core tables', 1, 101);
INSERT INTO project_tasks VALUES (502, 1, 'Setup indexes', 2, 102);
INSERT INTO project_tasks VALUES (503, 2, 'Auth implementation', 1, 102);
INSERT INTO task_comments VALUES (1, 501, 'Core tables finished', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 502, 'Indexes look good', 102, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Developer');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Senior Developer');
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
UPDATE employees SET seniority_level = 'Senior' WHERE salary > 80000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary <= 80000;
UPDATE projects SET priority_rank = 1 WHERE status = 'In Progress';
UPDATE projects SET priority_rank = 2 WHERE status = 'Planned';
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_milestone_project ON project_milestones(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_employee_dept ON employees(dept_id);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_comment_author ON task_comments(author_id);
CREATE INDEX idx_dept_budget ON departments(budget);
CREATE INDEX idx_emp_hire ON employees(hire_date);
CREATE INDEX idx_project_start ON projects(start_date);
CREATE INDEX idx_milestone_due ON project_milestones(due_date);
CREATE INDEX idx_assignment_role ON project_assignments(role_description);
CREATE INDEX idx_emp_name ON employees(last_name, first_name);
CREATE INDEX idx_task_desc ON project_tasks(task_description);
CREATE INDEX idx_comment_time ON task_comments(created_at);
CREATE INDEX idx_dept_created ON departments(created_at);
CREATE INDEX idx_emp_salary ON employees(salary);
CREATE INDEX idx_project_end ON projects(end_date);
CREATE INDEX idx_milestone_name ON project_milestones(milestone_name);
CREATE INDEX idx_task_id_milestone ON project_tasks(task_id, milestone_id);
CREATE INDEX idx_employee_id_dept ON employees(emp_id, dept_id);
CREATE INDEX idx_project_id_dept ON projects(project_id, dept_id);
CREATE INDEX idx_comment_id_task ON task_comments(comment_id, task_id);
CREATE INDEX idx_assignment_ids ON project_assignments(project_id, emp_id);
CREATE INDEX idx_emp_active ON employees(active);
CREATE INDEX idx_milestone_completed ON project_milestones(is_completed);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_task_assigned_priority ON project_tasks(assigned_to, priority);
CREATE INDEX idx_comment_author_time ON task_comments(author_id, created_at);
CREATE INDEX idx_emp_dept_salary ON employees(dept_id, salary);
CREATE INDEX idx_projects_dept_status ON projects(dept_id, status);
CREATE INDEX idx_milestone_project_due ON project_milestones(project_id, due_date);
CREATE INDEX idx_assignment_emp_role ON project_assignments(emp_id, role_description);
CREATE INDEX idx_employee_name_email ON employees(first_name, last_name, email);
CREATE INDEX idx_task_milestone_priority ON project_tasks(milestone_id, priority);
CREATE INDEX idx_comment_task_author ON task_comments(task_id, author_id);
CREATE INDEX idx_dept_budget_name ON departments(budget, dept_name);
CREATE INDEX idx_projects_status_priority ON projects(status, priority_rank);
CREATE INDEX idx_employees_active_salary ON employees(active, salary);
CREATE INDEX idx_milestones_completed_date ON project_milestones(is_completed, due_date);
CREATE INDEX idx_tasks_all_fields ON project_tasks(task_id, milestone_id, assigned_to, priority);
CREATE INDEX idx_comments_all_fields ON task_comments(comment_id, task_id, author_id, created_at);
CREATE INDEX idx_assignments_all_fields ON project_assignments(assignment_id, project_id, emp_id);