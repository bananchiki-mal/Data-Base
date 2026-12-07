db:
	psql -U postgres -f db/schema.sql
	psql -U postgres -d e.kilyanova -f db/seed.sql

dump:
	pg_dump -U postgres -d e.kilyanova > e.kilyanova.sql

check:
	psql -U postgres -v ON_ERROR_STOP=1 -f e.kilyanova.sql postgres
