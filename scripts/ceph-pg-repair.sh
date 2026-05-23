#!/bin/bash
# Find and repair inconsistent PGs
echo "Checking for inconsistent PGs..."
INCONSISTENT=$(ceph pg dump_stuck inconsistent 2>/dev/null | awk 'NR>1 {print $1}')

if [ -z "$INCONSISTENT" ]; then
    echo "No inconsistent PGs found."
    exit 0
fi

echo "Repairing inconsistent PGs..."
for pg in $INCONSISTENT; do
    echo "Repairing PG $pg..."
    ceph pg repair "$pg"
done
echo "Done. Monitor with: ceph -w"
