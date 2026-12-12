#!/bin/bash
# continuation of batch_all.sh (m <= 3 for the larger B1 cases to fit the time budget); sequential, resumable
cd "$(dirname "$0")"
while pgrep -f "run_b1_24320031" > /dev/null; do sleep 10; done
for P in 32003 31991; do for S in 1 2; do
  ./run_b1.sh 2 4 $P $S 3 3 1500
done; done
for KD in "1 3" "1 4" "2 3" "2 4" "3 3" "3 4"; do for P in 32003 31991; do for S in 1 2; do
  ./run_b2.sh $KD $P $S 4 4 0 1 3000
done; done; done
for KD in "1 3" "1 4" "2 3"; do for P in 32003 31991; do
  ./run_b2.sh $KD $P 1 4 4 1 0 1200
done; done
for D in 3 4; do for P in 32003 31991; do
  ./run_b1.sh 3 $D $P 1 3 2 2400
done; done
echo BATCH_ALL2_DONE
