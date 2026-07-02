#!/bin/sh
set -eu

# Roda depois do migrate.sh nativo da imagem supabase/postgres (que cria as
# roles supabase_admin/authenticator/etc.), evitando sobrescrever
# /docker-entrypoint-initdb.d inteiro. Ver docker-compose.yml (serviço db).
for sql in /docker-entrypoint-initdb.d/migrations/custom/*.sql; do
  [ -e "$sql" ] || continue
  echo "$0: running $sql"
  psql -v ON_ERROR_STOP=1 --no-password --no-psqlrc -U "${POSTGRES_USER:-postgres}" -d "${POSTGRES_DB:-postgres}" -f "$sql"
done
