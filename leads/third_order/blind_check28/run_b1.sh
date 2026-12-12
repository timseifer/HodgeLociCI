#!/bin/bash
# usage: run_b1.sh K D P SEED MMAX NA TIMEOUT  -- resumable: skips if log has DONE
cd "$(dirname "$0")"; mkdir -p logs
K=$1; D=$2; P=$3; S=$4; M=$5; NA=$6; TO=$7
LOG=logs/b1_k${K}_d${D}_p${P}_s${S}_m${M}.log
if grep -q '^DONE' "$LOG" 2>/dev/null; then echo "skip $LOG"; exit 0; fi
ulimit -v 2500000
echo "int K=$K; int Dd=$D; int PR=$P; int SEED=$S; int MMAX=$M; int NA=$NA;" > logs/.hdr_b1_$K$D$P$S
cat logs/.hdr_b1_$K$D$P$S b1_core.sing > logs/.run_b1_$K$D$P$S.sing
SECONDS=0; timeout $TO nice -n 19 Singular -q logs/.run_b1_$K$D$P$S.sing > "$LOG" 2>&1
echo "exit $? elapsed ${SECONDS}s" >> "$LOG"
