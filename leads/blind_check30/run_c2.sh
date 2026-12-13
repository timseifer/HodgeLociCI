#!/bin/bash
# claim 2 batch: one job at a time. args per job: p k d M seed nP degphi
cd /home/claude/HodgeLociCI
ulimit -v 3000000
for spec in "32003 1 3 4 21 3 1" "31991 1 3 4 22 3 1" "32003 1 4 4 23 3 1" "31991 1 4 4 24 3 1" "32003 2 3 4 25 3 1" "31991 2 3 4 26 3 1" \
            "32003 1 4 4 27 3 2" "31991 1 4 4 28 3 2" "32003 1 5 3 29 3 2" "32003 2 4 3 30 3 1" "32003 3 3 3 31 3 1" "32003 2 4 3 32 2 2"; do
  set -- $spec
  log=leads/blind_check30/logs/c2_p$1_k$2_d$3_M$4_s$5_dphi$7.log
  echo "start $spec $(date)" > $log
  nice -n 19 timeout 2400 M2 --script leads/blind_check30/c2_transport.m2 $spec >> $log 2>&1
  echo "exit $? $(date)" >> $log
done
