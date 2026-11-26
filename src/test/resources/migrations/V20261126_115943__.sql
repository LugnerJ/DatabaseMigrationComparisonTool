DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_viewer;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE project_teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(100),
    project_id INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    team_id INT,
    employee_id INT,
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (team_id) REFERENCES project_teams(team_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    assigned_to INT,
    deadline DATE,
    priority INT,
    completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2023-01-01', 50000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2023-02-01', 60000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@example.com', '2023-03-01', 55000.00);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (10, 'Engineering', 'Building A', 2);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (20, 'Marketing', 'Building B', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, dept_id) VALUES (100, 'Cloud Migration', '2024-01-01', '2024-12-31', 100000.00, 'In Progress', 10);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, dept_id) VALUES (200, 'Summer Campaign', '2024-06-01', '2024-09-01', 50000.00, 'Planned', 20);
INSERT INTO project_teams (team_id, team_name, project_id) VALUES (1, 'DevOps Squad', 100);
INSERT INTO project_teams (team_id, team_name, project_id) VALUES (2, 'Ads Team', 200);
INSERT INTO project_members (member_id, team_id, employee_id, role) VALUES (1, 1, 1, 'Developer');
INSERT INTO project_members (member_id, team_id, employee_id, role) VALUES (2, 1, 2, 'Lead');
INSERT INTO project_members (member_id, team_id, employee_id, role) VALUES (3, 2, 3, 'Manager');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority) VALUES (500, 100, 'Setup Servers', 1, '2024-02-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority) VALUES (501, 100, 'Data Migration', 2, '2024-03-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority) VALUES (600, 200, 'Draft Copy', 3, '2024-06-15', 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE departments ADD COLUMN open_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN requirements_doc TEXT;
ALTER TABLE project_teams ADD COLUMN team_charter TEXT;
ALTER TABLE project_teams ADD COLUMN meeting_day VARCHAR(20);
ALTER TABLE project_teams ADD COLUMN vpn_access BOOLEAN;
ALTER TABLE project_teams ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE project_teams ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_left INT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_mentor_id INT;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN is_fulltime BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INT;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (4, 'Bob', 'Brown', 'bob.b@example.com', '2023-04-01', 52000.00, 'James', '555-0100');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (5, 'Charlie', 'Davis', 'charlie.d@example.com', '2023-05-01', 53000.00, 'Anne', '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (6, 'Eve', 'Evans', 'eve.e@example.com', '2023-06-01', 54000.00, 'Marie', '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (7, 'Frank', 'Fischer', 'frank.f@example.com', '2023-07-01', 55000.00, 'Carl', '555-0103');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (8, 'Grace', 'Green', 'grace.g@example.com', '2023-08-01', 56000.00, 'Lee', '555-0104');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (9, 'Hank', 'Hill', 'hank.h@example.com', '2023-09-01', 57000.00, 'Ray', '555-0105');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (10, 'Ivy', 'Irwin', 'ivy.i@example.com', '2023-10-01', 58000.00, 'Sue', '555-0106');
INSERT INTO departments (dept_id, dept_name, location, manager_id, budget_code, office_floor) VALUES (30, 'Sales', 'Building C', 4, 'SLS-001', 1);
INSERT INTO departments (dept_id, dept_name, location, manager_id, budget_code, office_floor) VALUES (40, 'HR', 'Building D', 5, 'HR-001', 2);
INSERT INTO departments (dept_id, dept_name, location, manager_id, budget_code, office_floor) VALUES (50, 'IT', 'Building E', 6, 'IT-001', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, dept_id, priority_level) VALUES (300, 'System Upgrade', '2024-07-01', '2024-10-01', 75000.00, 'Planned', 50, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, dept_id, priority_level) VALUES (400, 'Hiring Drive', '2024-08-01', '2024-11-01', 25000.00, 'Active', 40, 3);
INSERT INTO project_teams (team_id, team_name, project_id, slack_channel) VALUES (3, 'SysAdmin', 300, '#sysadmin');
INSERT INTO project_teams (team_id, team_name, project_id, slack_channel) VALUES (4, 'Recruiters', 400, '#hr-hiring');
INSERT INTO project_members (member_id, team_id, employee_id, role, security_clearance) VALUES (4, 3, 7, 'Admin', 'High');
INSERT INTO project_members (member_id, team_id, employee_id, role, security_clearance) VALUES (5, 4, 8, 'Recruiter', 'Medium');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, estimated_hours) VALUES (700, 300, 'Patch OS', 7, '2024-07-15', 1, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, estimated_hours) VALUES (800, 400, 'Review Resumes', 8, '2024-08-15', 2, 40.0);