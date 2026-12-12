#!/bin/bash
# usage: run_b2.sh K D P SEED NPD NPS DOM2 DOM3 TIMEOUT -- resumable: skips if log has DONE
cd "$(dirname "$0")"; mkdir -p logs
K=$1; D=$2; P=$3; S=$4; NPD=$5; NPS=$6; M2=$7; M3=$8; TO=$9
LOG=logs/b2_k${K}_d${D}_p${P}_s${S}_m2${M2}_m3${M3}.log
if grep -q '^DONE' "$LOG" 2>/dev/null; then echo "skip $LOG"; exit 0; fi
ulimit -v 2500000
F=logs/.run_b2_${K}${D}${P}${S}${M2}${M3}.sing
echo "int K=$K; int Dd=$D; int PR=$P; int SEED=$S; int NPD=$NPD; int NPS=$NPS; int DOM2=$M2; int DOM3=$M3;" > $F
cat b2_core.sing >> $F
SECONDS=0; timeout $TO nice -n 19 Singular -q $F > "$LOG" 2>&1
echo "exit $? elapsed ${SECONDS}s" >> "$LOG"
