#!/bin/bash
# all B1 runs, sequential (one heavy job at a time); resumable
cd "$(dirname "$0")"
for K in 1 2 3; do for D in 3 4; do for P in 32003 31991; do for S in 1 2; do
  NA=3; TO=1500
  ./run_b1.sh $K $D $P $S 4 $NA $TO
done; done; done; done
echo BATCH_B1_DONE
