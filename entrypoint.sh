#!/bin/sh
set -eu

# Escape a value for safe embedding into a double-quoted JavaScript string:
# strip control characters, escape backslashes and double quotes.
escape_env() {
    printf '%s' "$1" | tr -d '\000-\037' | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'
}

# Replace environment variables in the config file template
{
    echo "window._env_ = {"
    echo "  SVIX_BASE_URL: \"$(escape_env "${SVIX_BASE_URL:-}")\","
    echo "  SVIX_TOKEN: \"$(escape_env "${SVIX_TOKEN:-}")\","
    echo "  SVIX_SAVE_TOKEN: \"$(escape_env "${SVIX_SAVE_TOKEN:-}")\""
    echo "};"
} > /usr/share/nginx/html/env-config.js
chmod 644 /usr/share/nginx/html/env-config.js

# Start Nginx
exec nginx -g "daemon off;"