-- Odoo refuses to start with a superuser database role since upstream
-- 89609aa5cfe3 (2026-11-12): "Odoo cannot run with superuser role".
-- CREATEDB is kept so the database manager can create databases. Installing
-- extensions (age, vector) and LOAD stay superuser-only: run those as the
-- cluster's bootstrap superuser, not as odoo.
DO $$
BEGIN
   IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'odoo') THEN
      CREATE ROLE odoo WITH LOGIN NOSUPERUSER CREATEDB PASSWORD 'odoo';
   ELSE
      ALTER ROLE odoo WITH LOGIN NOSUPERUSER CREATEDB PASSWORD 'odoo';
   END IF;
END $$;
SELECT rolname, rolsuper, rolcreatedb, rolcanlogin FROM pg_roles WHERE rolname = 'odoo';
