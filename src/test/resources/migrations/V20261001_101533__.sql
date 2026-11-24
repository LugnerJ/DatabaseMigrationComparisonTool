DROP VIEW IF EXISTS employee_summary_view;
DROP VIEW IF EXISTS department_financial_view;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE NOT NULL,
    country VARCHAR(100) NOT NULL,
    revenue NUMERIC(15, 2) NOT NULL CHECK (revenue >= 0),
    status VARCHAR(50) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'suspended', 'pending')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE departments (
    id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
    code VARCHAR(10) UNIQUE NOT NULL,
    floor_number INTEGER CHECK (floor_number BETWEEN -5 AND 100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL CHECK (email LIKE '%@%.%'),
    hire_date DATE NOT NULL CHECK (hire_date >= '1990-01-01'),
    job_title VARCHAR(150) NOT NULL,
    status VARCHAR(50) DEFAULT 'active' CHECK (status IN ('active', 'on_leave', 'terminated', 'suspended')),
    rating NUMERIC(3, 2) CHECK (rating >= 1.00 AND rating <= 5.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_project_dates CHECK (end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    hours_allocated NUMERIC(5, 2) NOT NULL CHECK (hours_allocated > 0 AND hours_allocated <= 168.00),
    role VARCHAR(100) DEFAULT 'contributor' NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    base_salary NUMERIC(15, 2) NOT NULL CHECK (base_salary > 0),
    bonus NUMERIC(15, 2) DEFAULT 0.00 CHECK (bonus >= 0),
    effective_date DATE NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE performance_reviews (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    reviewer_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    review_date DATE NOT NULL,
    score INTEGER NOT NULL CHECK (score BETWEEN 1 AND 10),
    feedback TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_reviewer_not_employee CHECK (reviewer_id <> employee_id)
);

ALTER TABLE companies ADD COLUMN last_audited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100) DEFAULT 'Global';

CREATE VIEW department_financial_view AS
SELECT 
    c.id AS company_id,
    c.name AS company_name,
    d.id AS department_id,
    d.name AS department_name,
    d.budget AS department_budget,
    COALESCE(SUM(s.base_salary), 0) AS total_base_salaries,
    COALESCE(SUM(s.bonus), 0) AS total_bonuses,
    COALESCE(SUM(s.base_salary + s.bonus), 0) AS total_compensation,
    COUNT(DISTINCT e.id) AS employee_count,
    CASE 
        WHEN d.budget > 0 THEN ROUND((COALESCE(SUM(s.base_salary + s.bonus), 0) / d.budget) * 100, 2)
        ELSE 0
    END AS budget_utilization_percentage,
    CASE
        WHEN COALESCE(SUM(s.base_salary + s.bonus), 0) > d.budget THEN 'OVER BUDGET'
        WHEN COALESCE(SUM(s.base_salary + s.bonus), 0) > (d.budget * 0.85) THEN 'WARNING: NEAR BUDGET'
        ELSE 'WITHIN BUDGET'
    END AS financial_health_status
FROM companies c
JOIN departments d ON c.id = d.company_id
LEFT JOIN employees e ON d.id = e.department_id AND e.status = 'active'
LEFT JOIN salaries s ON e.id = s.employee_id AND s.effective_date = (
    SELECT MAX(inner_s.effective_date)
    FROM salaries inner_s
    WHERE inner_s.employee_id = e.id
)
GROUP BY c.id, c.name, d.id, d.name, d.budget;

CREATE VIEW employee_summary_view AS
SELECT 
    e.id AS employee_id,
    CONCAT(e.last_name, ', ', e.first_name) AS full_name,
    e.email AS email_address,
    e.job_title,
    e.status AS employee_status,
    d.name AS department_name,
    c.name AS company_name,
    COALESCE(s.base_salary, 0) AS current_base_salary,
    COALESCE(s.bonus, 0) AS current_bonus,
    (COALESCE(s.base_salary, 0) + COALESCE(s.bonus, 0)) AS total_compensation,
    e.rating AS performance_rating,
    COALESCE(
        (SELECT AVG(pr.score) FROM performance_reviews pr WHERE pr.employee_id = e.id),
        0
    ) AS average_review_score,
    (
        SELECT STRING_AGG(p.name || ' (' || ep.role || ')', '; ')
        FROM employee_projects ep
        JOIN projects p ON ep.project_id = p.id
        WHERE ep.employee_id = e.id
    ) AS assigned_projects,
    CASE
        WHEN e.rating >= 4.50 THEN 'High Performer'
        WHEN e.rating >= 3.00 THEN 'Solid Contributor'
        WHEN e.rating IS NULL THEN 'Not Rated'
        ELSE 'Needs Improvement'
    END AS talent_segmentation,
    DENSE_RANK() OVER (PARTITION BY d.id ORDER BY (COALESCE(s.base_salary, 0) + COALESCE(s.bonus, 0)) DESC) AS compensation_rank_in_department
FROM employees e
JOIN departments d ON e.department_id = d.id
JOIN companies c ON d.company_id = c.id
LEFT JOIN salaries s ON e.id = s.employee_id AND s.effective_date = (
    SELECT MAX(inner_s.effective_date)
    FROM salaries inner_s
    WHERE inner_s.employee_id = e.id
);

INSERT INTO companies (name, registration_number, country, revenue, status, last_audited_at) VALUES
('Global Tech Corp', 'REG-12039120-X', 'United States', 54000000.00, 'active', CURRENT_TIMESTAMP - INTERVAL '30 days'),
('Innovate EU Ltd', 'REG-992312-EU', 'Germany', 12500000.00, 'active', CURRENT_TIMESTAMP - INTERVAL '15 days'),
('Apex Logistics', 'REG-88123-AP', 'Singapore', 8900000.00, 'active', CURRENT_TIMESTAMP - INTERVAL '5 days');

INSERT INTO departments (company_id, name, budget, code, floor_number, description) VALUES
(1, 'Engineering', 12000000.00, 'ENG-GTC', 14, 'Core platform development and infrastructure operations.'),
(1, 'Product Management', 3000000.00, 'PROD-GTC', 15, 'Product vision, strategy, and cross-functional delivery.'),
(1, 'Human Resources', 1500000.00, 'HR-GTC', 3, 'Talent acquisition, employee retention, and compliance.'),
(2, 'Research & Development', 4500000.00, 'RD-IEU', 2, 'Deep tech exploration, prototyping, and academic collaborations.'),
(3, 'Supply Chain Operations', 5000000.00, 'OPS-APEX', 1, 'Logistics path optimizations, fleet tracking, and warehouse dispatch.');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, status, rating) VALUES
(1, 'Alexander', 'Hamilton', 'a.hamilton@globaltech.com', '2018-03-12', 'Principal Infrastructure Architect', 'active', 4.85),
(1, 'Elizabeth', 'Schuyler', 'e.schuyler@globaltech.com', '2019-06-15', 'Senior Software Engineer', 'active', 4.20),
(1, 'John', 'Laurens', 'j.laurens@globaltech.com', '2021-11-01', 'Software Engineer II', 'active', 3.75),
(2, 'Angelica', 'Church', 'a.church@globaltech.com', '2017-01-20', 'Director of Product Management', 'active', 4.90),
(2, 'Aaron', 'Burr', 'a.burr@globaltech.com', '2020-05-10', 'Product Owner', 'on_leave', 3.10),
(3, 'Peggy', 'Peg', 'p.peg@globaltech.com', '2022-02-14', 'HR Operations Lead', 'active', 4.00),
(4, 'Marie', 'Curie', 'm.curie@innovate-eu.de', '2015-08-01', 'Chief Scientific Officer', 'active', 4.95),
(4, 'Albert', 'Einstein', 'a.einstein@innovate-eu.de', '2018-09-10', 'Senior Quantum Scientist', 'active', 4.60),
(5, 'Ferdinand', 'Magellan', 'f.magellan@apex-ops.sg', '2016-04-12', 'VP of Logistics & Route Optimization', 'active', 4.70);

INSERT INTO projects (name, budget, start_date, end_date, priority, target_market) VALUES
('Project Quantum Shift', 2500000.00, '2023-01-15', '2025-12-31', 'critical', 'Global Enterprises'),
('Project Nexus Logistics', 1200000.00, '2024-03-01', '2025-06-30', 'high', 'Southeast Asia'),
('Project Core SaaS Upgrades', 950000.00, '2024-05-01', '2024-11-30', 'medium', 'North America'),
('Project Employee Wellness 2.0', 150000.00, '2024-01-01', '2024-12-31', 'low', 'Internal');

INSERT INTO employee_projects (employee_id, project_id, hours_allocated, role) VALUES
(1, 3, 40.00, 'Lead System Engineer'),
(2, 3, 35.00, 'Backend API Architect'),
(3, 3, 45.00, 'Frontend Contributor'),
(4, 3, 10.00, 'Product Advisor'),
(4, 1, 30.00, 'Product Owner'),
(7, 1, 50.00, 'Principal Researcher'),
(8, 1, 60.00, 'Quantum Computing Architect'),
(9, 2, 45.00, 'Project Coordinator'),
(6, 4, 15.00, 'HR Project Champion');

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, currency) VALUES
(1, 165000.00 + (165000.00 * 0.05), 15000.00 * 1.10, '2024-01-01', 'USD'),
(2, 120000.00, 8000.00, '2024-01-01', 'USD'),
(3, 95000.00, 4500.00, '2024-01-01', 'USD'),
(4, 180000.00, 25000.00, '2024-01-01', 'USD'),
(5, 110000.00, 5000.00, '2024-01-01', 'USD'),
(6, 85000.00, 3000.00, '2024-01-01', 'USD'),
(7, 210000.00, 40000.00, '2024-01-01', 'EUR'),
(8, 175000.00, 20000.00, '2024-01-01', 'EUR'),
(9, 145000.00, 12000.00, '2024-01-01', 'SGD');

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, score, feedback) VALUES
(2, 1, '2023-12-15', 9, 'Elizabeth is an exceptionally reliable engineer who took complete ownership of our critical database partition migration project. She constantly demonstrates high technical competence and mentors junior staff effectively. Her communication with stakeholders can be slightly more proactive, but her overall impact is stellar.'),
(3, 2, '2023-12-10', 8, 'John has integrated into the backend team seamlessly. He has produced highly resilient and secure API endpoints and displays eager willingness to pick up complex assignments. For the next period, we expect him to lead minor design features independently.'),
(5, 4, '2023-11-28', 7, 'Aaron handles product planning tasks with thorough attention to detail. However, his collaboration with the engineering squads has experienced communication bottlenecks, partially resolved by implementing agile updates. We expect consistent support in agile refinement meetings going forward.'),
(8, 7, '2023-12-20', 10, 'Albert has demonstrated groundbreaking work in quantum algorithmic optimization. His publications have elevated our technical profile in scientific circles globally. His collaborative approach inside the research hub is highly valued and inspires the entire department.'),
(1, 4, '2023-12-18', 9, 'Alexander continues to drive our global infrastructure strategies. His architectural guidance for multi-region active-active deployments was key to keeping GTCs services uninterrupted during major scaling events.');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT USAGE ON SCHEMA public TO report_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_reader;