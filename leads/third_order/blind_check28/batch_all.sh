#!/bin/bash
# all runs, sequential (one heavy job at a time); resumable (each run skipped if its log has DONE)
cd "$(dirname "$0")"
for K in 1 2; do for D in 3 4; do for P in 32003 31991; do for S in 1 2; do
  ./run_b1.sh $K $D $P $S 4 3 1500
done; done; done; done
for KD in "1 3" "1 4" "2 3" "2 4" "3 3" "3 4"; do for P in 32003 31991; do for S in 1 2; do
  ./run_b2.sh $KD $P $S 4 4 0 1 3000
done; done; done
for KD in "1 3" "1 4" "2 3"; do for P in 32003 31991; do
  ./run_b2.sh $KD $P 1 4 4 1 0 1200
done; done
for S in 1 2; do for D in 3 4; do for P in 32003 31991; do
  ./run_b1.sh 3 $D $P $S 4 3 2400
done; done; done
echo BATCH_ALL_DONE
