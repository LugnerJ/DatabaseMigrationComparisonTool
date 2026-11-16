-- Reproducer for cedar_failure__0a000__do__do_not_implemented_yet__da81d6c7
-- Signature: CEDAR_FAILURE|0A000|DO|DO not implemented yet
-- Reduced from V20260918_192207__.sql: 44 -> 1 statements, 13 oracle runs
-- Postgres runs every statement cleanly

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_user WHERE usename = 'app_user') THEN
    CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_user WHERE usename = 'readonly_user') THEN
    CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_user WHERE usename = 'admin_user') THEN
    CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
END
$$;
