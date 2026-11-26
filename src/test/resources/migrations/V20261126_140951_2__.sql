DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_id INTEGER REFERENCES project_milestones(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Design', 'DSN', 200000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000, 1);
INSERT INTO projects (name, description, start_date, end_date, lead_id, status) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Initial Analysis', '2023-03-01');
INSERT INTO project_tasks (project_id, milestone_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 2, 'Audit current architecture', 1, 40);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50) DEFAULT 'Pending';
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET status = 'In Progress' WHERE priority > 2;
INSERT INTO departments (name, code, budget, location) VALUES ('HR', 'HRM', 150000.00, 'Building A');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 60000, 3);
UPDATE departments SET manager_id = 1 WHERE code = 'ENG';
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE project_tasks RENAME COLUMN details TO task_notes;
ALTER TABLE project_milestones RENAME COLUMN title TO milestone_name;
ALTER TABLE projects RENAME COLUMN name TO project_name;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME COLUMN name TO department_name;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE employees RENAME TO company_employees;
ALTER TABLE company_employees RENAME COLUMN first_name TO given_name;
ALTER TABLE company_employees RENAME COLUMN last_name TO family_name;
ALTER TABLE company_projects RENAME COLUMN project_name TO title;
ALTER TABLE company_departments RENAME COLUMN department_name TO dept_name;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE tasks RENAME COLUMN task_notes TO notes;
ALTER TABLE project_milestones RENAME TO milestones;
ALTER TABLE project_members RENAME TO assignments;
ALTER TABLE assignments RENAME COLUMN project_id TO p_id;
ALTER TABLE assignments RENAME COLUMN employee_id TO e_id;
ALTER TABLE tasks RENAME COLUMN assignee_id TO worker_id;
ALTER TABLE tasks RENAME COLUMN estimated_hours TO est_h;
ALTER TABLE tasks RENAME COLUMN actual_hours TO act_h;
ALTER TABLE company_projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE milestones ADD COLUMN complexity INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN difficulty VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN total_staff INTEGER DEFAULT 0;
ALTER TABLE company_projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE company_projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE assignments ADD COLUMN work_hours NUMERIC(5, 2);
ALTER TABLE company_employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_projects ADD COLUMN priority_score INTEGER;
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE assignments ADD COLUMN comment TEXT;
ALTER TABLE company_employees ADD COLUMN region VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN region VARCHAR(50);
ALTER TABLE milestones ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN region VARCHAR(50);
ALTER TABLE assignments ADD COLUMN region VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN join_year INTEGER;
ALTER TABLE company_departments ADD COLUMN join_year INTEGER;
ALTER TABLE company_projects ADD COLUMN join_year INTEGER;
ALTER TABLE milestones ADD COLUMN join_year INTEGER;
ALTER TABLE tasks ADD COLUMN join_year INTEGER;
ALTER TABLE assignments ADD COLUMN join_year INTEGER;
ALTER TABLE company_employees ADD COLUMN extra_info TEXT;
ALTER TABLE company_departments ADD COLUMN extra_info TEXT;
ALTER TABLE company_projects ADD COLUMN extra_info TEXT;
ALTER TABLE milestones ADD COLUMN extra_info TEXT;
ALTER TABLE tasks ADD COLUMN extra_info TEXT;
ALTER TABLE assignments ADD COLUMN extra_info TEXT;
ALTER TABLE company_employees ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE company_departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE company_projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE milestones ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE assignments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE company_employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE milestones ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;