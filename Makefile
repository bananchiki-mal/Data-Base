.PHONY: db dump check queries

# Создать базу заново и наполнить данными
db:
	psql -U postgres -d postgres -v ON_ERROR_STOP=1 -c 'DROP DATABASE IF EXISTS "e.kilyanova";'
	psql -U postgres -d postgres -v ON_ERROR_STOP=1 -c "CREATE DATABASE \"e.kilyanova\" WITH ENCODING 'UTF8' LC_COLLATE='C' LC_CTYPE='C' TEMPLATE=template0;"
	psql -U postgres -d e.kilyanova -v ON_ERROR_STOP=1 -f db/schema.sql
	psql -U postgres -d e.kilyanova -v ON_ERROR_STOP=1 -f db/seed.sql

# Сделать текстовый дамп (Plain) с созданием базы и очисткой
dump:
	pg_dump -U postgres --no-owner --no-privileges --clean --if-exists --create -d e.kilyanova > e.kilyanova.sql

# Проверить, что дамп загружается на чистом сервере без ошибок
check:
	psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f e.kilyanova.sql


# Выполнить все запросы из файла queries.sql
queries:
	psql -U postgres -d e.kilyanova -v ON_ERROR_STOP=1 -f queries/queries.sql
