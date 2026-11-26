DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 500000.00);
INSERT INTO projects (title, status, department_id) VALUES ('Core Migration', 'Active', 1);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN annual_revenue_target INTEGER;
ALTER TABLE departments ADD COLUMN performance_metric_key VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_title ON projects(title);
CREATE INDEX idx_emp_salary ON employees(salary);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_assign_role ON project_assignments(role);
CREATE INDEX idx_emp_hire ON employees(hire_date);
CREATE INDEX idx_proj_start ON projects(start_date);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_assign_date ON project_assignments(assigned_at);
CREATE INDEX idx_emp_name ON employees(last_name, first_name);
CREATE INDEX idx_proj_client ON projects(client_name);
CREATE INDEX idx_dept_budget ON departments(budget);
CREATE INDEX idx_emp_active ON employees(active_status);
CREATE INDEX idx_proj_confidential ON projects(is_confidential);
CREATE INDEX idx_dept_region ON departments(region);
CREATE INDEX idx_emp_tax ON employees(tax_id);
CREATE INDEX idx_proj_type ON projects(project_type);
CREATE INDEX idx_assign_pk ON project_assignments(id);
CREATE INDEX idx_emp_pk ON employees(id);
CREATE INDEX idx_proj_pk ON projects(id);
CREATE INDEX idx_dept_pk ON departments(id);
CREATE INDEX idx_emp_phone ON employees(phone_number);
CREATE INDEX idx_proj_priority ON projects(priority_level);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_emp_middle ON employees(middle_name);