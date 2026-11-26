DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_roles (
    role_id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employee_profiles(employee_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_assigned VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 250000.00);

INSERT INTO company_roles (title, access_level, description) VALUES ('Admin', 10, 'Full system access');
INSERT INTO company_roles (title, access_level, description) VALUES ('Manager', 5, 'Project and personnel oversight');
INSERT INTO company_roles (title, access_level, description) VALUES ('Developer', 3, 'Code and task execution');
INSERT INTO company_roles (title, access_level, description) VALUES ('Analyst', 3, 'Data reporting');
INSERT INTO company_roles (title, access_level, description) VALUES ('Intern', 1, 'Limited access');

INSERT INTO employee_profiles (full_name, email, department_id, role_id) VALUES ('Alice Smith', 'alice@company.com', 1, 1);
INSERT INTO employee_profiles (full_name, email, department_id, role_id) VALUES ('Bob Jones', 'bob@company.com', 1, 3);
INSERT INTO employee_profiles (full_name, email, department_id, role_id) VALUES ('Charlie Brown', 'charlie@company.com', 2, 2);
INSERT INTO employee_profiles (full_name, email, department_id, role_id) VALUES ('Diana Prince', 'diana@company.com', 3, 4);
INSERT INTO employee_profiles (full_name, email, department_id, role_id) VALUES ('Evan Wright', 'evan@company.com', 4, 3);

INSERT INTO projects (project_name, status, owner_id) VALUES ('Database Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, owner_id) VALUES ('Cloud Infrastructure', 'Planned', 1);
INSERT INTO projects (project_name, status, owner_id) VALUES ('Q3 Marketing Campaign', 'Active', 3);
INSERT INTO projects (project_name, status, owner_id) VALUES ('HR Portal Upgrade', 'Completed', 3);
INSERT INTO projects (project_name, status, owner_id) VALUES ('Financial Audit', 'Active', 5);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Schema Design', 1, 2, '2024-12-01 09:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Data Backup', 1, 2, '2024-12-05 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (3, 'Campaign Creative', 2, 4, '2024-11-20 12:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (4, 'Portal Testing', 3, 3, '2024-11-10 10:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (5, 'Report Generation', 1, 5, '2024-12-15 15:00:00+00');

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN seniority_score INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN base_salary NUMERIC(15, 2);
ALTER TABLE employee_profiles ADD COLUMN annual_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_effort_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_effort_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;