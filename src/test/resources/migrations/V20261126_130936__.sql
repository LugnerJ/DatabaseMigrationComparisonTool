DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours NUMERIC(6, 2)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT NOT NULL,
    commented_by INTEGER REFERENCES employees(emp_id),
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'R&D', 'Building E', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (1, 'John', 'Doe', 'jdoe@example.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (2, 'Jane', 'Smith', 'jsmith@example.com', 1, 98000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (3, 'Alice', 'Brown', 'abrown@example.com', 2, 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (4, 'Bob', 'White', 'bwhite@example.com', 3, 82000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (5, 'Charlie', 'Black', 'cblack@example.com', 5, 110000.00);

INSERT INTO projects (project_id, project_name, manager_id, start_date, status) VALUES (1, 'Database Migration', 1, '2023-01-01', 'in-progress');
INSERT INTO projects (project_id, project_name, manager_id, start_date, status) VALUES (2, 'Website Overhaul', 2, '2023-02-15', 'planned');
INSERT INTO projects (project_id, project_name, manager_id, start_date, status) VALUES (3, 'Cloud Transition', 5, '2023-03-10', 'planned');

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (1, 1, 'Schema Design', '2023-02-01');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (2, 1, 'Data Migration', '2023-03-01');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (3, 2, 'UI Prototyping', '2023-04-01');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1, 1, 'Setup Tables', 1, 20.00);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (2, 1, 'Write Migrations', 2, 40.00);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (3, 2, 'Design Mockups', 4, 30.00);

INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (1, 1, 'Started working on the schema.', 1);
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (2, 1, 'Schema looks good.', 2);
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (3, 2, 'Need to review SQL constraints.', 1);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 1, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (2, 1, 2, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (3, 2, 4, 'Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);