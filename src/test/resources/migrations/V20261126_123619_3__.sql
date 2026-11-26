DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100)
);
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2022-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2023-03-22', 2);
INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2024-01-01', 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 2, 40);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE employee_profiles_profile_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO application_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN manager_approval_required BOOLEAN DEFAULT TRUE;
COMMENT ON TABLE employees IS 'Table storing core employee details for the entire organization.';
COMMENT ON TABLE departments IS 'Table defining internal department structures and budgetary info.';
COMMENT ON COLUMN employees.email IS 'Primary email address used for system login.';
COMMENT ON COLUMN departments.budget IS 'Annual operational budget for the department.';
COMMENT ON COLUMN project_tasks.estimated_hours IS 'Estimated man-hours required to complete this task.';
COMMENT ON COLUMN project_assignments.workload_percentage IS 'Percentage of total working time allocated to this project.';
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_department_name ON departments(name);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_employee_dept ON employees(department_id);
CREATE INDEX idx_profile_employee ON employee_profiles(employee_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_dept_head ON departments(head_manager_id);
CREATE INDEX idx_employee_hire_date ON employees(hire_date);
CREATE INDEX idx_project_dates ON projects(start_date, end_date);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_assignment_role ON project_assignments(role);