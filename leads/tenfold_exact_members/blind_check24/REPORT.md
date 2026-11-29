# Blind check 24 (AI-written, unreviewed)
Own code: k3.m2, td.m2, td_sat4.m2; logs: pts.log, modp.log, tdqq.log, tdp.log, tdsat4.log.
Instances: QQ, setRandomSeed 1, random draws in the order of pf1_section.m2 (with "full" completion f on P^10) and
td1_general_member.m2. Mod p = reduction of that QQ member mod 32003 (denominators prime to p).

K3 side
- S n {Psi=0} over QQ: dim 0, degree 56, HF 1,9,28,47,55,56,56; 55 conditions on quartics. EXACT. CONFIRMED.
- Sing(f) of degree 56 over QQ: NOT RUN over QQ (11-variable Jacobian too slow). Mod 32003 of the same member: degree 56,
  all on t=0. Over QQ: degree 56 follows only by an argument (ARG: the 56 points lie in Sing over QQ, and length cannot
  go up from QQ to mod p). UNCLEAR as an EXACT claim.
- Mod 32003: reduced, length 56, saturated HF 1,9,28,47,55,56,56. MOD p. CONFIRMED.

Two-determinant side
- T5 in X: EXACT. CONFIRMED.
- Singular scheme of the section x_11=0 has degree 72: MOD p CONFIRMED. Over QQ: only that the 72-point scheme
  D n {Q1=0} has degree 72 and lies in Sing (EXACT).
- At most 71 conditions on quartics: EXACT CONFIRMED (unsaturated ideal HF(4) = 71, which bounds the saturated one).
  Exactly 71: MOD p only (saturated HF 1,10,36,62,71,72,72 mod 32003); the QQ saturation timed out.
