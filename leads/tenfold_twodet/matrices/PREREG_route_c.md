# Pre-registration: route (c) of STALL_NOTE.md -- longer exact series for the second matrix (28 Nov 2026)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Written before the order-30 data exist.
Owner: "Let's go for it" (option 1: replace the paper chain (S) of D-W-MINUS1-IS-TWO-DET-CLOSURE by a computation).

Why: the second matrix B failed for precision only (STALL_NOTE.md): G_B's symmetry algebra is separated from its 9th
near-field by about eps^13, while the truncation noise of order-19 series falls like eps^16. The noise of order-N
series falls like eps^(N-3); with N = 30 at eps = 1/800 the separation becomes about (1/800)^14 = 1e-41 relative.
Data: the arc extended EXACTLY over QQ(zeta_6) by mx3_extend_arc.m2 from 19 to 25 terms (done, 11.5 min) and on to
30 (running), the periods of the 330 quartic monomials to order 30 by mx0_export_periods.m2; in parallel MOD 31981 to
order about 41 (modp/mx3p.m2, modp/mx0p.m2; checked against the exact data: identical on T_1..T_22 and on all
330 x 20 period coefficients to order 19) as a cross-check.
Run: mx4_pipeline.py at eps = 1/800 with N = 30 and about 250 digits (unchanged code).
Predictions (each falsifiable):
- M1: Cat(2,2) again 12 + 6 + 18, the 18 now at about eps^27 (noise), not eps^20.
- M2: G_B: exactly 8 vector fields, the 9th singular value about eps^13 with the noise about 1e-80 below it.
- M3: the 8 fields of G_B form sl_3 (structure constants to 1e-30 or better); detrep3 returns B with
  det B = G_B to 1e-30 relative.
- M4 (the pre-registered M7 of PREREG_matrices.md): det A + det B = F_eps to the noise level.
What each outcome means:
- M1-M4 pass: both matrices exist at this eps to high precision -- the second half of step 3 of (S)'s replacement.
  Still NOT done after that: the matrices as series in eps, the flat limit of T, its class at the cubic of D.
- M2 fails (9 fields, or the 9th not separated): the precision diagnosis was wrong; record.
- M3 fails with M2 passing: G_B's symmetry algebra is not sl_3 -- G_B might not be a 3 x 3 determinant at all, which
  would contradict D-DEGENERATION-ALONG-ARC's numbers and weaken (S); record as such.
Nothing here concerns the Hodge conjecture directly; all classes in this lead are classes of algebraic cycles.

## Progress (29 Nov 2026, early)

- EXACT: the arc extended to 25 terms (arc_true_order25.txt; mx3_extend_arc.m2 19 -> 25, 11.5 min).
- MOD 31981: the arc to 31 terms (modp/arc_order31_mod31981.txt), in steps (19 -> 22 -> 25 -> 28 -> 31); identical to
  the exact arc on T_1..T_22 (checked), and the mod-p period export identical to the exact one on 330 x 20 coefficients.
- Two problems: (1) the exact script fails beyond 25 terms (no terms written for N = 28, 31; likely the "degree of
  zero" bug fixed in modp/mx3p.m2; a patched exact copy is modp/mx3x_zero_guard.m2, not yet run to completion);
  (2) mod p, steps from 31 to 34 (and larger steps earlier) wrote no new terms: not diagnosed (the diagnostic runs were
  killed by an environment interruption). Each step costs 10-20 minutes.
- Not yet reached: the exact order-30 data that route (c) needs; the pipeline run (M1-M4) has not been started.
