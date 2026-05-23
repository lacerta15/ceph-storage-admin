#!/bin/bash
# Procedure to replace a failed OSD
OSD_ID="${1:?Usage: $0 <osd_id>}"

echo "=== Replacing OSD.$OSD_ID ==="
echo "Step 1: Take OSD out"
ceph osd out "$OSD_ID"
sleep 5

echo "Step 2: Stop OSD service"
systemctl stop "ceph-osd@${OSD_ID}"

echo "Step 3: Remove from CRUSH"
ceph osd crush remove "osd.${OSD_ID}"
ceph auth del "osd.${OSD_ID}"
ceph osd rm "$OSD_ID"

echo "Step 4: Ready to replace disk. After replacement, run:"
echo "  ceph-volume lvm create --data /dev/sdX"
echo "  ceph osd reweight-by-utilization"
