#!/bin/bash
cd /home/claude/HodgeLociCI/leads/blind_check29
ulimit -v 3000000
for spec in "32003 F6" "32003 F8" "31991 F1" "31991 F2" "31991 F6" "31991 F8"; do set -- $spec
  timeout 1500 nice -n 19 M2 --script c_socle.m2 $1 $2 7 > logs/c_$2_$1.log 2>&1; echo "exit $?" >> logs/c_$2_$1.log
done
