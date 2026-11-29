#!/bin/bash
cd /home/claude/hodgelocici
for p in $(cat /home/claude/work/crt/primes.txt); do
  for sg in 1 -1; do
    t=$([ $sg = 1 ] && echo p || echo m)
    [ -s /home/claude/work/crt/q_${p}_$t.txt ] && continue
    M2 --script /home/claude/work/crt/table330.m2 $p /home/claude/work/crt/t330_${p}_$t.txt $sg > /dev/null 2>&1
    nice -n 5 python3 -I /home/claude/agent_per/per330.py 30 /home/claude/work/crt/o_${p}_$t.txt $p /home/claude/work/crt/t330_${p}_$t.txt /home/claude/work/crt/q_${p}_$t.txt > /dev/null 2>&1 && echo "$p $t ok"
  done
done
echo ALL DONE
