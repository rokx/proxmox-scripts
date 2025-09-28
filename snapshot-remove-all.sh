#!/usr/bin/env bash

# Used in V8.4.1

for CTID in $(pct list | awk 'NR>1 {print $1}'); do
  SNAPSHOTS=$(pct listsnapshot "$CTID" 2>/dev/null | awk 'NR>1{print prev} {prev=$2}')

  if [ -z "$SNAPSHOTS" ]; then
    echo "No snapshots for CT $CTID, skipping."
    continue
  fi

  for SNAP in $SNAPSHOTS; do
    echo "Deleting snapshot '$SNAP' from CT $CTID"
    pct delsnapshot "$CTID" "$SNAP"
  done

done
