#!/bin/bash
# B2 runs, sequential; waits for the B1 batch (one heavy job at a time); resumable
cd "$(dirname "$0")"
while pgrep -f batch_b1.sh > /dev/null; do sleep 20; done
for KD in "1 3" "1 4" "2 3" "2 4" "3 3" "3 4"; do for P in 32003 31991; do for S in 1 2; do
  ./run_b2.sh $KD $P $S 4 4 0 1 3000
done; done; done
# fraction-field cross-checks (M2) on small cases
for KD in "1 3" "1 4" "2 3"; do for P in 32003 31991; do
  ./run_b2.sh $KD $P 1 4 4 1 0 1200
done; done
echo BATCH_B2_DONE
