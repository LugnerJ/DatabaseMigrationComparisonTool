DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Support', 150000.00, 'Building E');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (104, 'David', 'Davis', 'david@company.com', '2022-07-19', 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (105, 'Eve', 'White', 'eve@company.com', '2023-02-10', 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (2, 'Mobile App Launch', '2024-02-01', '2024-08-01', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (3, 'Market Research', '2024-03-01', '2024-06-01', 'Completed');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (4, 'Hiring Drive', '2024-04-01', '2024-09-01', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5, 'New Portal', '2024-05-01', '2024-10-01', 'Active');
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (1, 1, 'Analyze Infrastructure', 'Deep dive into legacy systems', 1);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (2, 1, 'Create Deployment Pipeline', 'Setup CI/CD', 2);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (3, 2, 'Design UX', 'Sketch prototypes', 1);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (4, 2, 'Build API', 'Node.js implementation', 2);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (5, 3, 'Survey Customers', 'Email outreach', 3);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (6, 4, 'Screen Candidates', 'HR screening process', 1);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (7, 4, 'Interview Round 1', 'Department lead review', 2);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (8, 5, 'Develop Frontend', 'React components', 1);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (9, 5, 'Integrate Backend', 'REST API binding', 2);
INSERT INTO project_tasks (task_id, project_id, title, description, priority) VALUES (10, 5, 'QA Testing', 'Cross-browser check', 3);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (1, 101, 1, 'Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (2, 102, 1, 'DevOps Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (3, 103, 2, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (4, 104, 4, 'Recruiter');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (5, 105, 3, 'Analyst');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (6, 101, 5, 'Technical Lead');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (7, 102, 5, 'Software Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (8, 103, 2, 'Designer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (9, 104, 4, 'HR Manager');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (10, 105, 3, 'Marketing Lead');
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE employees ADD COLUMN language_skill VARCHAR(20);
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_assignments ADD COLUMN entry_mode VARCHAR(20);