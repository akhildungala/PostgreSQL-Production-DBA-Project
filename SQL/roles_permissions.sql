CREATE ROLE ecommerce_admin LOGIN PASSWORD 'Admin@123';

CREATE ROLE ecommerce_developer LOGIN PASSWORD 'Dev@123';

CREATE ROLE ecommerce_analyst LOGIN PASSWORD 'Analyst@123';

GRANT USAGE ON SCHEMA ecommerce TO ecommerce_developer, ecommerce_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA ecommerce
TO ecommerce_developer;

GRANT SELECT
ON ALL TABLES IN SCHEMA ecommerce
TO ecommerce_analyst;

ALTER DEFAULT PRIVILEGES IN SCHEMA ecommerce
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO ecommerce_developer;

ALTER DEFAULT PRIVILEGES IN SCHEMA ecommerce
GRANT SELECT ON TABLES TO ecommerce_analyst;