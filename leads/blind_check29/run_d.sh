#!/bin/bash
cd /home/claude/HodgeLociCI/leads/blind_check29
ulimit -v 2000000
for spec in "32003 11 random" "32003 12 random" "32003 13 random" "31991 21 random" "31991 22 random" "31991 23 planted" "32003 14 lsq" "31991 24 lsq" "32003 15 conic" "31991 25 conic" "32003 16 conic" "0 31 intnet" "0 32 intnet"; do
  set -- $spec
  timeout 900 nice -n 19 M2 --script d_pencil.m2 $1 $2 $3 > logs/d_$3_$1_s$2.log 2>&1; echo "exit $?" >> logs/d_$3_$1_s$2.log
done
