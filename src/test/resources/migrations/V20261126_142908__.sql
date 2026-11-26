DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employee_contacts;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS project_statuses;
DROP TABLE IF EXISTS project_categories;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    priority_level INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_statuses (
    id SERIAL PRIMARY KEY,
    status_name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    is_terminal BOOLEAN DEFAULT FALSE
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT DEFAULT 0,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE employee_contacts (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    secondary_email VARCHAR(255)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    completion_percentage INT DEFAULT 0,
    notes TEXT
);

CREATE TABLE company_assets (
    id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) UNIQUE,
    asset_type VARCHAR(100),
    purchase_date DATE,
    assigned_employee_id INT REFERENCES employees(id)
);

CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    resource_name VARCHAR(255),
    quantity INT,
    last_audit_date DATE
);

CREATE TABLE employee_projects (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    category_id INT REFERENCES project_categories(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES employee_projects(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    status_id INT REFERENCES project_statuses(id),
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN priority_rank INT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN internal_description TEXT;
ALTER TABLE employee_contacts ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE company_assets ADD COLUMN maintenance_schedule_months INT;
ALTER TABLE project_milestones ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN approved_by_manager_id INT REFERENCES employees(id);
ALTER TABLE department_resources ADD COLUMN resource_cost_per_unit NUMERIC(10, 2);
ALTER TABLE employee_projects ADD COLUMN project_budget_limit NUMERIC(15, 2);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO staff_user;

INSERT INTO project_categories (name, priority_level, internal_description) VALUES ('Development', 1, 'Software engineering tasks'), ('Design', 2, 'UI/UX interface tasks'), ('Infrastructure', 3, 'Server and cloud architecture');
INSERT INTO project_statuses (status_name, description, is_terminal) VALUES ('Backlog', 'Not started', FALSE), ('In Progress', 'Active development', FALSE), ('Testing', 'Awaiting QA', FALSE), ('Completed', 'Finished project', TRUE);
INSERT INTO departments (dept_name, location_code, budget, internal_code) VALUES ('Engineering', 'Bldg-A', 500000.00, 'ENG-001'), ('Design', 'Bldg-B', 200000.00, 'DSN-002'), ('Operations', 'Bldg-C', 300000.00, 'OPS-003');

INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('John', 'Doe', 'j.doe@company.com', 'Senior Developer', 1), ('Jane', 'Smith', 'j.smith@company.com', 'UI Designer', 2), ('Alice', 'Brown', 'a.brown@company.com', 'Ops Lead', 3);
INSERT INTO employee_projects (employee_id, project_title, category_id) VALUES (1, 'Cloud Migration', 3), (2, 'New Web Portal', 2), (3, 'Datacenter Upgrade', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_id, estimated_hours) VALUES (1, 'Infrastructure audit', 1, 1, 40), (2, 'Login Page Mockup', 2, 2, 20), (3, 'Cooling system check', 3, 2, 10);
INSERT INTO company_assets (asset_tag, asset_type, assigned_employee_id) VALUES ('LTP-001', 'Laptop', 1), ('LTP-002', 'Laptop', 2), ('MTR-001', 'Monitor', 3);
INSERT INTO department_resources (department_id, resource_name, quantity, resource_cost_per_unit) VALUES (1, 'AWS Credits', 1000, 1.00), (2, 'Design Software License', 5, 250.00);
INSERT INTO employee_contacts (employee_id, phone_number, office_extension) VALUES (1, '555-0101', 'x101'), (2, '555-0102', 'x102'), (3, '555-0103', 'x103');
INSERT INTO project_milestones (milestone_name, due_date, completion_percentage) VALUES ('Architecture Review', '2023-12-01', 100), ('Beta Launch', '2024-01-15', 50);