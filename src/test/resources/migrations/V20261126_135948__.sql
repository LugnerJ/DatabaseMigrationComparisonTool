DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;

GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON TABLE employees TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT ON TABLE project_members TO developer_user;
GRANT SELECT, UPDATE ON TABLE project_tasks TO developer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 85000.00, 1);

INSERT INTO projects (title, description, department_id) VALUES ('Alpha Deployment', 'Infrastructure migration project', 1);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Setup DB Schema', 1, 'in-progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'API Integration', 2, 'pending');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employees(employee_id);
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 40;
ALTER TABLE project_members ADD COLUMN vacation_days INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_required INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE projects ADD COLUMN roadmap_link TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_members ADD COLUMN project_role_notes TEXT;
ALTER TABLE project_members ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN linked_in_profile TEXT;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN icebox_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_points INT;
ALTER TABLE projects ADD COLUMN kickoff_date DATE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);