#!/bin/bash
# Comprehensive Ceph health check
echo "=== Ceph Cluster Health ==="
ceph health detail

echo ""
echo "=== OSD Status ==="
ceph osd stat
ceph osd df tail | tail -5

echo ""
echo "=== Pool Usage ==="
ceph df detail | head -40

echo ""
echo "=== Monitor Status ==="
ceph mon stat

echo ""
echo "=== PG Status ==="
ceph pg stat
