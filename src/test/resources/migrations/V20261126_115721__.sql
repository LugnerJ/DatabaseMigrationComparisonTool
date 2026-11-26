DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    department_code TEXT UNIQUE,
    location_city TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority_level INTEGER,
    managed_by_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    technical_stack TEXT,
    repository_url TEXT,
    documentation_link TEXT,
    jira_board_url TEXT,
    deployment_server TEXT
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name TEXT,
    estimated_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    status TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_details TO developer_user;
GRANT SELECT ON project_milestones TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT UPDATE(status) ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN address_line_1 TEXT;
ALTER TABLE employees ADD COLUMN address_line_2 TEXT;
ALTER TABLE employees ADD COLUMN zip_code TEXT;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE projects ADD COLUMN classification TEXT;
ALTER TABLE project_details ADD COLUMN security_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO departments (department_id, department_name, department_code, location_city, budget) VALUES (1, 'Engineering', 'ENG', 'Berlin', 1000000);
INSERT INTO departments (department_id, department_name, department_code, location_city, budget) VALUES (2, 'Design', 'DES', 'Paris', 500000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-01', 80000, 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', 2, '2021-05-15', 75000, 'Senior Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, managed_by_employee_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 1);
INSERT INTO project_details (detail_id, project_id, description, technical_stack, repository_url, security_level) VALUES (1, 1, 'Migrating core services', 'Postgres, Go', 'https://git.internal/cloud', 3);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed, completion_percentage) VALUES (1, 1, 'Phase 1', '2023-06-01', TRUE, 100);
INSERT INTO project_tasks (task_id, milestone_id, task_name, estimated_hours, assigned_employee_id, status, priority_weight) VALUES (1, 1, 'Refactor DB', 40, 1, 'Done', 5);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (2, 1, 2, 'UI Lead', 50);
INSERT INTO departments (department_id, department_name, department_code, location_city, budget) VALUES (3, 'HR', 'HR', 'London', 200000);
INSERT INTO departments (department_id, department_name, department_code, location_city, budget) VALUES (4, 'Sales', 'SLS', 'New York', 300000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (3, 'Alice', 'Brown', 'alice.brown@company.com', 3, '2019-03-10', 60000, 'HR Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (4, 'Bob', 'White', 'bob.white@company.com', 4, '2022-02-20', 90000, 'Sales Director');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, managed_by_employee_id) VALUES (2, 'Market Analysis', '2023-02-01', '2023-08-01', 'In Progress', 2, 4);
INSERT INTO project_details (detail_id, project_id, description, technical_stack, repository_url, security_level) VALUES (2, 2, 'Customer sentiment', 'Python, R', 'https://git.internal/marketing', 2);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed, completion_percentage) VALUES (2, 2, 'Data Cleaning', '2023-04-01', FALSE, 50);
INSERT INTO project_tasks (task_id, milestone_id, task_name, estimated_hours, assigned_employee_id, status, priority_weight) VALUES (2, 2, 'Clean Data', 20, 4, 'In Progress', 3);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (3, 2, 4, 'Project Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (4, 2, 3, 'HR Oversight', 10);
INSERT INTO departments (department_id, department_name, department_code, location_city, budget) VALUES (5, 'Legal', 'LGL', 'Tokyo', 400000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (5, 'Charlie', 'Green', 'charlie.green@company.com', 5, '2018-06-05', 110000, 'Legal Counsel');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, managed_by_employee_id) VALUES (3, 'Compliance Audit', '2023-09-01', '2023-10-01', 'Planned', 3, 5);
INSERT INTO project_details (detail_id, project_id, description, technical_stack, repository_url, security_level) VALUES (3, 3, 'Audit review', 'Excel', 'https://git.internal/legal', 5);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed, completion_percentage) VALUES (3, 3, 'Initial Audit', '2023-09-15', FALSE, 0);
INSERT INTO project_tasks (task_id, milestone_id, task_name, estimated_hours, assigned_employee_id, status, priority_weight) VALUES (3, 3, 'Review Docs', 60, 5, 'Pending', 4);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (5, 3, 5, 'Lead Consultant', 100);