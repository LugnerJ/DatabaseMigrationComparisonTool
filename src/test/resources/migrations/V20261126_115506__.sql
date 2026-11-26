DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');

INSERT INTO employees (department_id, full_name, email, role, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 'Lead Dev', 120000);
INSERT INTO employees (department_id, full_name, email, role, salary) VALUES (1, 'Bob Jones', 'bob@company.com', 'Dev', 90000);
INSERT INTO employees (department_id, full_name, email, role, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', 'Manager', 85000);
INSERT INTO employees (department_id, full_name, email, role, salary) VALUES (3, 'David White', 'david@company.com', 'Sales Rep', 70000);
INSERT INTO employees (department_id, full_name, email, role, salary) VALUES (5, 'Eve Black', 'eve@company.com', 'PM', 110000);

INSERT INTO projects (department_id, title, budget, status) VALUES (1, 'Cloud Migration', 50000, 'In Progress');
INSERT INTO projects (department_id, title, budget, status) VALUES (2, 'Brand Refresh', 25000, 'Planning');
INSERT INTO projects (department_id, title, budget, status) VALUES (5, 'New App Launch', 100000, 'Active');

INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (3, 5, 'Manager');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Migrate Users', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Design UI', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Write API', 1, 60);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN hours_worked SET DEFAULT 0;
ALTER TABLE employees RENAME COLUMN full_name TO employee_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO description;
ALTER TABLE project_members RENAME COLUMN role_in_project TO responsibility;

COMMENT ON TABLE employees IS 'Table for storing internal employee data';
COMMENT ON TABLE projects IS 'Table for storing project portfolio';
COMMENT ON COLUMN employees.salary IS 'Annual gross salary';
COMMENT ON COLUMN projects.budget IS 'Approved project budget';
COMMENT ON COLUMN departments.dept_name IS 'Official name of the department';
COMMENT ON COLUMN project_tasks.deadline IS 'Target date for completion';
COMMENT ON COLUMN project_members.hours_worked IS 'Total tracked hours';
COMMENT ON TABLE project_tasks IS 'Individual tasks per project';
COMMENT ON COLUMN project_tasks.priority IS '1-5 scale';
COMMENT ON COLUMN projects.project_name IS 'The official name of the project';
COMMENT ON COLUMN employees.employee_name IS 'Full name as per legal records';
COMMENT ON COLUMN departments.budget_limit IS 'Max spend limit';
COMMENT ON TABLE departments IS 'Company organizational units';
COMMENT ON TABLE project_members IS 'Link between employees and projects';
COMMENT ON COLUMN projects.status IS 'Current lifecycle stage';
COMMENT ON COLUMN employees.phone_number IS 'Direct work extension';
COMMENT ON COLUMN employees.email IS 'Company email address';
COMMENT ON COLUMN projects.start_date IS 'Kickoff date';
COMMENT ON COLUMN projects.end_date IS 'Estimated completion date';
COMMENT ON COLUMN employees.hire_date IS 'Date joined company';