#!/bin/sh
set -e

# A container that was killed leaves its pid file behind, which blocks the next start.
rm -f tmp/pids/server.pid

# Only prepare the database when starting the web server, not for one-off commands.
case "$*" in
  *"rails server"*)
    bundle exec rake db:migrate db:seed
    ;;
esac

exec "$@"
