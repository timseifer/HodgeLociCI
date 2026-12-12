#!/bin/bash
# t5 runs for the quartic sixfold (k = 3, d = 4); resumable (each M2 run skips finished c values). Run from the repo root.
cd "$(dirname "$0")/../.."
for spec in "31991 1 sparse" "32003 2 sparse" "31991 2 sparse" "32003 3 dense" "31991 3 dense"; do
  set -- $spec; o=leads/third_order/t5out/k3d4_s$2_p$1_$3; [ $3 = sparse ] && o=leads/third_order/t5out/k3d4_s$2_p$1
  extra=""; [ $3 = dense ] && extra=dense
  nice -n 10 timeout 5400 M2 --script leads/third_order/t5_transport_interp.m2 $1 $2 3 4 6 1000 $o $extra > $o.log 2>&1
  nice -n 10 python3 leads/third_order/t5_reconstruct.py $1 $o > $o.summary 2>&1
  tail -1 $o.summary
done
