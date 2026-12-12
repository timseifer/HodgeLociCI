#!/bin/bash
# extra B2 instances for the decisive case (k,d) = (3,4); waits for batch_all3 (one heavy job at a time)
cd "$(dirname "$0")"
while pgrep -f batch_all3.sh > /dev/null; do sleep 20; done
for S in 3 4 5 6; do for P in 32003 31991; do
  ./run_b2.sh 3 4 $P $S 6 4 0 1 1500
done; done
echo BATCH_EXTRA_DONE
