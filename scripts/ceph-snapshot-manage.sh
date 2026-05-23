#!/bin/bash
# RBD snapshot management
POOL="${CEPH_POOL:-rbd}"
IMAGE="${1:?Usage: $0 <image> [create|list|rollback|purge]}"
ACTION="${2:-list}"

case "$ACTION" in
    create)
        SNAP="snap-$(date +%Y%m%d-%H%M%S)"
        rbd snap create "$POOL/$IMAGE@$SNAP"
        echo "Snapshot created: $SNAP"
        ;;
    list)
        rbd snap ls "$POOL/$IMAGE"
        ;;
    rollback)
        SNAP="${3:?Snapshot name required}"
        rbd snap rollback "$POOL/$IMAGE@$SNAP"
        ;;
    purge)
        rbd snap purge "$POOL/$IMAGE"
        echo "All snapshots purged for $IMAGE"
        ;;
esac
