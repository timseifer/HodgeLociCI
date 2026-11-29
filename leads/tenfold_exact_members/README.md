# Exact members (29 Nov 2026)

Scripts by a subagent of the session (planning task for "options 2 and 3"); checked by blind check 24 (separate
agent, own code: blind_check24/). AI-written, unreviewed.
- k3x_member.m2: the K3 / Pfaffian side of the tenfold rung (D-TENFOLD-PFAFFIAN-K3): over QQ (seed 1) 56 points
  imposing 55 conditions on quartics (EXACT); MOD 32003 the singular scheme of the section is reduced of length 56 with
  saturated Hilbert function 1,9,28,47,55,56,56. The singular scheme itself was not computed over QQ (its degree 56 in
  characteristic 0 follows by semicontinuity, ARG).
- tdx_member.m2: a member l1 Q1 + l2 Q2 + det A + det B of the tenfold two-determinant family (seed 1): over QQ, T5 lies
  in X, the 72-point scheme lies in the singular scheme, at most 71 conditions on quartics (EXACT, upper bound); MOD 32003
  exactly 71 (saturated Hilbert function 1,10,36,62,71,72,72) and the singular scheme of degree 72.
Commands (repository root): M2 --script leads/tenfold_exact_members/k3x_member.m2 QQ 1 ; ... 32003 1 ;
M2 --script leads/tenfold_exact_members/tdx_member.m2 QQ 1 E3|E4u|E5 ; ... 32003 1 (paths inside may point to the agent's
work folder; adjust).
