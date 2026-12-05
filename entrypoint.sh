#!/bin/sh
set -e

DATA_DIR=/code/data

# Started as root (the default): make the data directory (database and logs)
# belong to PUID:PGID, then run the app as that user. PUID=0 keeps running as root.
if [ "$(id -u)" = "0" ]; then
    PUID="${PUID:-3333}"
    PGID="${PGID:-3333}"
    case "$PUID" in ''|*[!0-9]*) echo "PUID must be a number, got '$PUID'" >&2; exit 1 ;; esac
    case "$PGID" in ''|*[!0-9]*) echo "PGID must be a number, got '$PGID'" >&2; exit 1 ;; esac

    mkdir -p "$DATA_DIR"
    # only touch files that don't already belong to PUID:PGID, so restarts stay fast
    find "$DATA_DIR" \( ! -user "$PUID" -o ! -group "$PGID" \) -exec chown "$PUID:$PGID" {} + \
        || echo "warning: could not change ownership of $DATA_DIR to $PUID:$PGID" >&2

    exec su-exec "$PUID:$PGID" "$@"
fi

# Started as another user (docker run --user / compose user:): run as that user.
# The data directory must already be writable by it.
exec "$@"
