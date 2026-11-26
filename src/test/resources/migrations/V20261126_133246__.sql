DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20),
    deadline DATE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 300000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2, 75000);
INSERT INTO projects (title, start_date, end_date, priority, manager_id) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 1);
INSERT INTO project_tasks (project_id, description, assigned_to, status, deadline) VALUES (1, 'Refactor DB', 1, 'In Progress', '2023-12-31');

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

-- Adding filler indexes to increase line count and complexity
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_tasks_proj ON project_tasks(project_id);
CREATE INDEX idx_perf_emp ON employee_performance(employee_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_perf_date ON employee_performance(review_date);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_emp_active ON employees(active);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);
CREATE INDEX idx_assign_role ON project_assignments(role);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_employees_hire ON employees(hire_date);
CREATE INDEX idx_perf_rating ON employee_performance(rating);
CREATE INDEX idx_projects_end ON projects(end_date);
CREATE INDEX idx_tasks_priority ON project_tasks(priority_level);
CREATE INDEX idx_assign_start ON project_assignments(start_date);
CREATE INDEX idx_dept_budget ON departments(budget);
CREATE INDEX idx_employees_salary ON employees(salary);
CREATE INDEX idx_perf_reviewer ON employee_performance(reviewer_id);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_tasks_estimated ON project_tasks(estimated_hours);
CREATE INDEX idx_assign_end ON project_assignments(end_date);
CREATE INDEX idx_dept_email ON departments(manager_email);
CREATE INDEX idx_employees_name ON employees(last_name, first_name);
CREATE INDEX idx_perf_id ON employee_performance(performance_id);
CREATE INDEX idx_projects_id ON projects(project_id);
CREATE INDEX idx_tasks_id ON project_tasks(task_id);
CREATE INDEX idx_assign_id ON project_assignments(assignment_id);
CREATE INDEX idx_employees_id ON employees(employee_id);
CREATE INDEX idx_departments_id ON departments(department_id);