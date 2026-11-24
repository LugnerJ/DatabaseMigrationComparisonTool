DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP SEQUENCE IF EXISTS seq_review_id;
DROP SEQUENCE IF EXISTS seq_history_id;
DROP SEQUENCE IF EXISTS seq_project_id;
DROP SEQUENCE IF EXISTS seq_emp_id;
DROP SEQUENCE IF EXISTS seq_dept_id;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_reporter;
DROP ROLE IF EXISTS migration_analyst;

CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reporter WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE seq_dept_id START WITH 100 INCREMENT BY 10;
CREATE SEQUENCE seq_emp_id START WITH 1000 INCREMENT BY 1;
CREATE SEQUENCE seq_project_id START WITH 5000 INCREMENT BY 5;
CREATE SEQUENCE seq_history_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_review_id START WITH 1 INCREMENT BY 1;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY DEFAULT nextval('seq_dept_id'),
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY DEFAULT nextval('seq_emp_id'),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY DEFAULT nextval('seq_project_id'),
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE employee_projects (
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE salary_history (
    history_id INTEGER PRIMARY KEY DEFAULT nextval('seq_history_id'),
    emp_id INTEGER REFERENCES employees(emp_id),
    old_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approved_by VARCHAR(150)
);

CREATE TABLE performance_reviews (
    review_id INTEGER PRIMARY KEY DEFAULT nextval('seq_review_id'),
    emp_id INTEGER REFERENCES employees(emp_id),
    reviewer_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    next_review_date DATE
);

INSERT INTO departments (dept_name, budget) VALUES
('Executive and Strategy', 2500000.00),
('Research and Development', 6500000.00),
('Customer Success and Support', 1200000.00),
('Sales and Marketing Operations', 3500000.00),
('Human Resources and Culture', 750000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, is_manager)
SELECT 
    d.dept_id,
    names.first_name,
    names.last_name,
    LOWER(names.first_name || '.' || names.last_name || '@company.internal'),
    (d.budget * 0.12) + (random() * 15000),
    CURRENT_DATE - (CAST(random() * 1200 AS INT) * INTERVAL '1 day'),
    TRUE
FROM departments d
CROSS JOIN (
    VALUES 
    ('Charles', 'Xavier'), 
    ('Erik', 'Lensherr'), 
    ('Emma', 'Frost')
) AS names(first_name, last_name)
WHERE d.dept_name = 'Executive and Strategy';

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, is_manager)
SELECT 
    d.dept_id,
    names.first_name,
    names.last_name,
    LOWER(names.first_name || '.' || names.last_name || '@company.internal'),
    (d.budget * 0.02) + (random() * 25000),
    CURRENT_DATE - (CAST(random() * 2000 AS INT) * INTERVAL '1 day'),
    FALSE
FROM departments d
CROSS JOIN (
    VALUES 
    ('Logan', 'Howlett'), 
    ('Scott', 'Summers'), 
    ('Jean', 'Grey'), 
    ('Ororo', 'Munroe'),
    ('Hank', 'McCoy'), 
    ('Bobby', 'Drake'), 
    ('Marie', 'DAncanto'), 
    ('Piotr', 'Rasputin'),
    ('Kurt', 'Wagner'), 
    ('Kitty', 'Pryde')
) AS names(first_name, last_name)
WHERE d.dept_name = 'Research and Development';

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, is_manager)
SELECT 
    d.dept_id,
    names.first_name,
    names.last_name,
    LOWER(names.first_name || '.' || names.last_name || '@company.internal'),
    (d.budget * 0.04) + (random() * 12000),
    CURRENT_DATE - (CAST(random() * 1500 AS INT) * INTERVAL '1 day'),
    FALSE
FROM departments d
CROSS JOIN (
    VALUES 
    ('Warren', 'Worthington'), 
    ('Alex', 'Summers'), 
    ('Lorna', 'Dane'), 
    ('Lucas', 'Bishop')
) AS names(first_name, last_name)
WHERE d.dept_name = 'Sales and Marketing Operations';

INSERT INTO projects (project_name, budget, start_date, end_date, lead_emp_id, status)
SELECT 
    'Initiative ' || d.dept_name || ' Gen-' || CAST(FLOOR(random() * 10) AS VARCHAR),
    d.budget * 0.25,
    CURRENT_DATE - (CAST(random() * 180 AS INT) * INTERVAL '1 day'),
    CURRENT_DATE + (CAST(random() * 365 AS INT) * INTERVAL '1 day'),
    (SELECT emp_id FROM employees WHERE dept_id = d.dept_id ORDER BY random() LIMIT 1),
    'ACTIVE'
FROM departments d
WHERE d.budget > 1000000.00;

INSERT INTO employee_projects (emp_id, project_id, role_assigned, hours_allocated)
SELECT 
    e.emp_id,
    p.project_id,
    CASE 
        WHEN e.is_manager THEN 'Sponsor'
        WHEN random() > 0.6 THEN 'Lead Architect'
        WHEN random() > 0.3 THEN 'Senior Engineer'
        ELSE 'Contributor'
    END,
    CASE 
        WHEN e.is_manager THEN 10.00
        ELSE 20.00 + (random() * 20.00)
    END
FROM employees e
JOIN projects p ON p.budget > 100000.00
WHERE e.dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'Research and Development')
  AND random() > 0.35;

INSERT INTO salary_history (emp_id, old_salary, new_salary, change_date, approved_by)
SELECT 
    e.emp_id,
    e.salary * 0.85,
    e.salary,
    e.hire_date + (CAST(random() * 365 AS INT) * INTERVAL '1 day'),
    'Automated Migration Process'
FROM employees e
WHERE e.hire_date < CURRENT_DATE - INTERVAL '1 year';

INSERT INTO performance_reviews (emp_id, reviewer_id, review_date, rating, comments, next_review_date)
SELECT 
    e.emp_id,
    (SELECT emp_id FROM employees WHERE is_manager = TRUE AND dept_id = e.dept_id LIMIT 1),
    CURRENT_DATE - INTERVAL '3 months',
    CAST(3 + FLOOR(random() * 3) AS INTEGER),
    'Review compiled automatically. Performance consistently aligns with expectation milestones. Individual growth plans are execution-ready.',
    CURRENT_DATE + INTERVAL '9 months'
FROM employees e
WHERE e.is_manager = FALSE 
  AND EXISTS (SELECT 1 FROM employees WHERE is_manager = TRUE AND dept_id = e.dept_id);

GRANT ALL PRIVILEGES ON TABLE departments, employees, projects, employee_projects, salary_history, performance_reviews TO migration_admin;
GRANT SELECT ON TABLE departments, employees, projects, employee_projects, salary_history, performance_reviews TO migration_reporter;
GRANT SELECT, INSERT, UPDATE ON TABLE performance_reviews TO migration_analyst;

GRANT ALL PRIVILEGES ON SEQUENCE seq_dept_id, seq_emp_id, seq_project_id, seq_history_id, seq_review_id TO migration_admin;
GRANT SELECT ON SEQUENCE seq_dept_id, seq_emp_id, seq_project_id, seq_history_id, seq_review_id TO migration_reporter;