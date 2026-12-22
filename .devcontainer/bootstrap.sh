#!/usr/bin/env bash
# Bootstrap the AMS AI OS devcontainer environment.
#
# 1. Verifies docker compose is available.
# 2. Generates the git-ignored local secrets (config.toml + .env) from the
#    conf/app.docker.toml template, but ONLY when both files are absent.
#    If exactly one of them exists the script fails instead of overwriting.
# 3. Validates the merged compose configuration, starts the stack with the
#    loopback-only port overrides, and verifies the web endpoint responds.
set -euo pipefail

# Always operate from the repository root (parent of .devcontainer/).
cd "$(dirname "${BASH_SOURCE[0]}")/.."

# Generated secrets/config must never be readable beyond the owner.
umask 077

TEMPLATE_CONFIG="conf/app.docker.toml"
CONFIG_FILE="config.toml"
ENV_FILE=".env"
COMPOSE=(docker compose -f docker-compose.yml -f .devcontainer/compose.private.yml)
WEB_URL="http://127.0.0.1:8082/"

echo "==> Verifying docker compose availability"
if ! docker compose version >/dev/null 2>&1; then
  echo "ERROR: docker compose is not available in this environment." >&2
  exit 1
fi
docker compose version

if [[ ! -f "$TEMPLATE_CONFIG" ]]; then
  echo "ERROR: template $TEMPLATE_CONFIG not found." >&2
  exit 1
fi

config_exists=0
env_exists=0
[[ -f "$CONFIG_FILE" ]] && config_exists=1
[[ -f "$ENV_FILE" ]] && env_exists=1

if [[ "$config_exists" -eq 1 && "$env_exists" -eq 1 ]]; then
  echo "==> $CONFIG_FILE and $ENV_FILE already exist; keeping them untouched."
elif [[ "$config_exists" -eq 1 || "$env_exists" -eq 1 ]]; then
  echo "ERROR: exactly one of $CONFIG_FILE / $ENV_FILE exists." >&2
  echo "Refusing to overwrite existing files. Remove both or restore both, then re-run." >&2
  exit 1
else
  echo "==> Verifying $CONFIG_FILE and $ENV_FILE are ignored by git"
  if ! git check-ignore -q "$CONFIG_FILE"; then
    echo "ERROR: $CONFIG_FILE is not covered by .gitignore; refusing to generate it." >&2
    exit 1
  fi
  if ! git check-ignore -q "$ENV_FILE"; then
    echo "ERROR: $ENV_FILE is not covered by .gitignore; refusing to generate it." >&2
    exit 1
  fi

  echo "==> Generating secrets with python3 secrets.token_hex"
  ADMIN_PASSWORD="$(python3 -c 'import secrets; print(secrets.token_hex(16))')"
  DB_PASSWORD="$(python3 -c 'import secrets; print(secrets.token_hex(24))')"
  JWT_SECRET_VALUE="$(python3 -c 'import secrets; print(secrets.token_hex(32))')"
  RPC_SHARED_SECRET="$(python3 -c 'import secrets; print(secrets.token_hex(32))')"

  echo "==> Rendering $CONFIG_FILE from $TEMPLATE_CONFIG"
  python3 -c '
import re
import sys

template_path, out_path, admin_pw, db_pw, jwt_pw = sys.argv[1:6]

with open(template_path, encoding="utf-8") as fh:
    text = fh.read()

admin_marker = "password = \"admin123\""
if text.count(admin_marker) != 1:
    sys.exit("ERROR: expected exactly one admin123 password line in the template")
text = text.replace(admin_marker, "password = \"%s\"" % admin_pw)

db_marker = "password = \"memoh123\""
if text.count(db_marker) != 2:
    sys.exit("ERROR: expected exactly two memoh123 password lines in the template")
text = text.replace(db_marker, "password = \"%s\"" % db_pw)

text, n = re.subn(r"jwt_secret = \"[^\"]*\"", "jwt_secret = \"%s\"" % jwt_pw, text)
if n != 1:
    sys.exit("ERROR: expected exactly one jwt_secret line in the template")

with open(out_path, "w", encoding="utf-8") as fh:
    fh.write(text)
' "$TEMPLATE_CONFIG" "$CONFIG_FILE" "$ADMIN_PASSWORD" "$DB_PASSWORD" "$JWT_SECRET_VALUE"

  echo "==> Writing $ENV_FILE with generated secrets"
  {
    printf 'POSTGRES_PASSWORD=%s\n' "$DB_PASSWORD"
    printf 'PGVECTOR_PASSWORD=%s\n' "$DB_PASSWORD"
    printf 'MEMOH_INTERNAL_RPC_SHARED_SECRET=%s\n' "$RPC_SHARED_SECRET"
    printf 'MEMOH_SERVER_MEMORY_LIMIT=4g\n'
    printf 'MEMOH_SERVER_GOMEMLIMIT=3GiB\n'
  } > "$ENV_FILE"
fi

echo "==> Validating merged compose configuration"
"${COMPOSE[@]}" config --quiet

echo "==> Starting the stack"
"${COMPOSE[@]}" up -d --wait --wait-timeout 300

echo "==> Container status"
"${COMPOSE[@]}" ps

echo "==> Verifying web endpoint $WEB_URL"
curl --fail --silent --show-error --max-time 15 "$WEB_URL" >/dev/null

echo "==> Bootstrap complete: AMS AI OS web UI is responding at $WEB_URL"
