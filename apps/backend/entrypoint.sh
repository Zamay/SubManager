#!/bin/sh
set -e

PUID=${PUID:-1000}
PGID=${PGID:-1000}

CURRENT_UID=$(id -u submanager 2>/dev/null || echo "")
CURRENT_GID=$(id -g submanager 2>/dev/null || echo "")

if [ "$CURRENT_UID" != "$PUID" ] || [ "$CURRENT_GID" != "$PGID" ]; then
    deluser submanager 2>/dev/null || true
    delgroup submanager 2>/dev/null || true
    addgroup -g "$PGID" submanager
    adduser -u "$PUID" -G submanager -S -D submanager
    chown -R submanager:submanager /pb
fi

chown -R submanager:submanager /pb/pb_data
exec su-exec submanager /pb/pocketbase "$@"
