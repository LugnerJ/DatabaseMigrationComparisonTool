-- Reproducer for state_mismatch__tabledata__value_diff__jsonb__d9eea25d
-- Signature: STATE_MISMATCH|tableData|VALUE_DIFF|jsonb
-- Reduced from V20260923_081745__.sql: 42 -> 2 statements, 116 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    record_id INT,
    performed_by VARCHAR(100),
    old_data JSONB,
    new_data JSONB
);

INSERT INTO audit_logs (table_name, action_type, record_id, performed_by, old_data, new_data) VALUES
('employees', 'INSERT', 1, 'migration_admin_user', NULL, '{"first_name": "Alice", "last_name": "Smith", "salary": 245000.00}'::jsonb),
('employees', 'INSERT', 2, 'migration_admin_user', NULL, '{"first_name": "Charlie", "last_name": "Brown", "salary": 185000.00}'::jsonb),
('salary_history', 'INSERT', 1, 'migration_admin_user', NULL, '{"employee_id": 1, "previous_salary": 220000.00, "new_salary": 245000.00}'::jsonb);
