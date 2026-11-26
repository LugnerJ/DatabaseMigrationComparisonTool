DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    last_updated TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES project_members(member_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated INTEGER
);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000, 'Engineer');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (5001, 'Cloud Migration', '2023-06-01', '2024-06-01', 'Active', 101);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_02;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_02;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_02;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects RENAME COLUMN status TO current_state;
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_members_proj ON project_members(project_id);
CREATE INDEX idx_assignments_task ON project_assignments(task_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_projects_status ON projects(current_state);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_dept_name ON departments(department_label);
CREATE INDEX idx_profiles_emp ON employee_profiles(employee_id);
CREATE INDEX idx_members_emp ON project_members(employee_id);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_assignments_member ON project_assignments(member_id);
CREATE INDEX idx_proj_start ON projects(start_date);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_dept_location ON departments(office_location);
CREATE INDEX idx_employees_job ON employees(job_title);
CREATE INDEX idx_projects_end ON projects(end_date);
CREATE INDEX idx_members_role ON project_members(role_name);
CREATE INDEX idx_tasks_description ON project_tasks(task_description);
CREATE INDEX idx_comments_text ON task_comments(comment_text);
CREATE INDEX idx_profiles_skills ON employee_profiles(skills);
CREATE INDEX idx_employees_salary ON employees(salary);
CREATE INDEX idx_departments_budget ON departments(budget_limit);
CREATE INDEX idx_assignments_hours ON project_assignments(hours_allocated);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_employees_hire ON employees(hire_date);
CREATE INDEX idx_profiles_last_updated ON employee_profiles(last_updated);
CREATE INDEX idx_tasks_id ON project_tasks(task_id);
CREATE INDEX idx_projects_id ON projects(project_id);
CREATE INDEX idx_employees_id ON employees(emp_id);
CREATE INDEX idx_departments_id ON departments(dept_id);
CREATE INDEX idx_members_id ON project_members(member_id);
CREATE INDEX idx_comments_id ON task_comments(comment_id);
CREATE INDEX idx_assignments_id ON project_assignments(assignment_id);
CREATE INDEX idx_profiles_id ON employee_profiles(profile_id);
CREATE INDEX idx_employees_last_name ON employees(last_name);
CREATE INDEX idx_employees_first_name ON employees(first_name);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_project_members_employee_id ON project_members(employee_id);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_task_comments_author_id ON task_comments(author_id);
CREATE INDEX idx_project_assignments_member_id ON project_assignments(member_id);
CREATE INDEX idx_project_assignments_task_id ON project_assignments(task_id);
CREATE INDEX idx_employee_profiles_employee_id ON employee_profiles(employee_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_departments_dept_id ON departments(dept_id);
CREATE INDEX idx_projects_project_id ON projects(project_id);
CREATE INDEX idx_project_tasks_task_id ON project_tasks(task_id);
CREATE INDEX idx_task_comments_comment_id ON task_comments(comment_id);
CREATE INDEX idx_project_members_member_id ON project_members(member_id);
CREATE INDEX idx_project_assignments_assignment_id ON project_assignments(assignment_id);
CREATE INDEX idx_employee_profiles_profile_id ON employee_profiles(profile_id);
CREATE INDEX idx_employees_emp_id ON employees(emp_id)