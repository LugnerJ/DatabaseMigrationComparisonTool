DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_user;
CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    company_id INT NOT NULL REFERENCES companies(id),
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INT NOT NULL REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INT NOT NULL REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'TODO'
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(id),
    employee_id INT NOT NULL REFERENCES employees(id),
    hours_allocated INT DEFAULT 0,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
ALTER TABLE companies ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
INSERT INTO companies (name, tax_id) VALUES ('Global Tech', 'TX-1001');
INSERT INTO departments (company_id, name) VALUES (1, 'Engineering');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@tech.com', '2020-01-01');
INSERT INTO projects (manager_id, title, start_date) VALUES (1, 'Cloud Migration', '2023-05-01');
INSERT INTO project_milestones (project_id, name, due_date) VALUES (1, 'Phase 1', '2023-07-01');
INSERT INTO project_tasks (milestone_id, title) VALUES (1, 'Initial Setup');
INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_title ON projects(title);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_comp_name ON companies(name);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_milestone_due ON project_milestones(due_date);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_assign_task ON project_assignments(task_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_dept_comp ON departments(company_id);
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_start ON projects(start_date);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_milestone_proj ON project_milestones(project_id);
CREATE INDEX idx_task_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_comp_tax ON companies(tax_id);
CREATE INDEX idx_emp_name ON employees(last_name, first_name);
CREATE INDEX idx_dept_active ON departments(is_active);
CREATE INDEX idx_proj_budget ON projects(budget);
CREATE INDEX idx_milestone_comp ON project_milestones(is_completed);
CREATE INDEX idx_task_title ON project_tasks(title);
CREATE INDEX idx_assign_date ON project_assignments(assignment_date);
CREATE INDEX idx_emp_hire ON employees(hire_date);
CREATE INDEX idx_comp_created ON companies(created_at);
CREATE INDEX idx_proj_end ON projects(end_date);
CREATE INDEX idx_dept_loc ON departments(office_location);
CREATE INDEX idx_emp_salary ON employees(salary);
CREATE INDEX idx_proj_priority ON projects(priority_level);
CREATE INDEX idx_task_est ON project_tasks(estimated_hours);
CREATE INDEX idx_milestone_name ON project_milestones(name);
CREATE INDEX idx_assign_hours ON project_assignments(hours_allocated);
CREATE INDEX idx_emp_phone ON employees(phone_number);
CREATE INDEX idx_proj_desc ON projects(description);
CREATE INDEX idx_task_all ON project_tasks(status, priority);
CREATE INDEX idx_milestone_all ON project_milestones(due_date, is_completed);
CREATE INDEX idx_assign_all ON project_assignments(employee_id, task_id);
CREATE INDEX idx_comp_addr ON companies(address);
CREATE INDEX idx_dept_code ON departments(internal_code);
CREATE INDEX idx_projects_manager_idx ON projects(manager_id);
CREATE INDEX idx_employees_dept_idx ON employees(department_id);
CREATE INDEX idx_tasks_milestone_idx ON project_tasks(milestone_id);
CREATE INDEX idx_assignments_task_idx ON project_assignments(task_id);
CREATE INDEX idx_milestones_project_idx ON project_milestones(project_id);
CREATE INDEX idx_departments_company_idx ON departments(company_id)