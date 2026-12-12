-- Loads the TPC-H tables. PostgreSQL runs the scripts in data/ in name order,
-- so this runs after schema.sql has created the tables (order follows the foreign keys).
\copy region     FROM '/docker-entrypoint-initdb.d/region.tbl'     WITH (FORMAT csv, DELIMITER '|')
\copy nation     FROM '/docker-entrypoint-initdb.d/nation.tbl'     WITH (FORMAT csv, DELIMITER '|')
\copy supplier   FROM '/docker-entrypoint-initdb.d/supplier.tbl'   WITH (FORMAT csv, DELIMITER '|')
\copy part       FROM '/docker-entrypoint-initdb.d/part.tbl'       WITH (FORMAT csv, DELIMITER '|')
\copy supplypart FROM '/docker-entrypoint-initdb.d/supplypart.tbl' WITH (FORMAT csv, DELIMITER '|')
\copy customer   FROM '/docker-entrypoint-initdb.d/customer.tbl'   WITH (FORMAT csv, DELIMITER '|')
\copy orders     FROM '/docker-entrypoint-initdb.d/orders.tbl'     WITH (FORMAT csv, DELIMITER '|')
\copy orderline  FROM '/docker-entrypoint-initdb.d/orderline.tbl'  WITH (FORMAT csv, DELIMITER '|')
