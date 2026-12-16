db:
	psql -U postgres -c "DROP DATABASE IF EXISTS e.kilyanova;"
	psql -U postgres -c "CREATE DATABASE e.kilyanova WITH ENCODING 'UTF8' LC_COLLATE='C' LC_CTYPE='C' TEMPLATE=template0;"
	psql -U postgres -d e.kilyanova -f db/schema.sql
	psql -U postgres -d e.kilyanova -f db/seed.sql

dump:
	pg_dump -U postgres --clean --if-exists --create -d e.kilyanova > e.kilyanova.sql

check:
	psql -U postgres -v ON_ERROR_STOP=1 -f e.kilyanova.sql postgres
