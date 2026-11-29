#!/bin/bash
cd /home/claude/hodgelocici
for p in $(cat /home/claude/work/crt/primes.txt); do
  for sg in 1 -1; do
    t=$([ $sg = 1 ] && echo p || echo m)
    [ -s /home/claude/work/crt/o_${p}_$t.txt ] && continue
    M2 --script /home/claude/work/crt/prep.m2 $p $sg /home/claude/work/mx/arc25_exact.txt /home/claude/work/crt/a_${p}_$t.txt /home/claude/work/crt/t_${p}_$t.txt > /dev/null 2>&1
    nice -n 5 python3 -I /home/claude/agent_diag/py/arcext.py 31 /home/claude/work/crt/a_${p}_$t.txt $p /home/claude/work/crt/t_${p}_$t.txt /home/claude/work/crt/o_${p}_$t.txt 2>&1 | grep RESULT | sed "s/^/$p $t: /"
  done
done
echo ALL DONE
