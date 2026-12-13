#!/bin/bash
# claim 1 batch: one job at a time
cd /home/claude/HodgeLociCI
ulimit -v 3000000
for spec in "31081 4 2 4 11 4" "31121 4 2 3 12 4" "31081 5 1 4 13 4" "31081 5 3 3 14 4" "31121 5 3 3 15 3" "31081 4 4 2 16 3" "31121 4 4 2 17 3"; do
  set -- $spec
  log=leads/blind_check30/logs/c1_p$1_d$2_k$3.log
  echo "start $spec $(date)" > $log
  nice -n 19 timeout 3000 M2 --script leads/blind_check30/c1_fermat.m2 $spec >> $log 2>&1
  echo "exit $? $(date)" >> $log
done
