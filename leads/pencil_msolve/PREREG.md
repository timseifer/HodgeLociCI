# Pre-registration: the balanced regime at a split pencil-type point by F4 (msolve). 30 Nov 2026

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Written before any run. Registry: O-PENCIL-REGIME (STUCK),
D-PENCIL-REDUCTION-TO-W (the reduction, PAPER_ARGUMENT_AI; checked by C21), D-PENCIL-W-ALGEBRA (w, EXACT),
N-LOW-DEGREE-CERTIFICATES-PENCIL (Singular std / slimgb timed out; do-not-repeat honoured: different engine, msolve F4),
N-NUMERICAL-RANDOM-START-SEARCH (numerics worthless; not used). Credit: the reduction and w are Team T1's (session of
the rStation papers); the next step "run an F4 engine at one non-symmetric split point modulo a prime" is O-PENCIL-REGIME's.

System. w = the explicit polynomial of D-PENCIL-REDUCTION-TO-W, instance z = (1, 2, 4, -1), a = (3, 1, 0, -3), reduced
mod p (denominators only 2, 3, 5). A net of cubics hbar_0..2 on Pi = P^2 (coordinates v0, v1, v2), R_h = k[v]/(hbar).
Unknowns: tau_1, tau_2 linear forms (6 coefficients), q_1, q_2 quadrics (12 coefficients). Equations: dw/dt_i(tau, q) = 0
in (R_h)_5 (dim 3; 6 equations) and dw/dn_a(tau, q) = 0 in (R_h)_4 (dim 6; 12 equations), i.e. the critical points of
tau, q -> Res_h[w(tau, q)] (Gorenstein duality, socle degree 6). Weighted homogeneous (tau weight 1, q weight 2). A
"balanced solution" is a solution with q != 0 (D-PENCIL-REDUCTION-TO-W (d)). Over the algebraic closure such a solution
can be rescaled to L(q) = 1 for a random linear form L on the 12 q-coordinates (unless all solutions with q != 0 have
L(q) = 0, probability about deg/p). So the test system is: the 18 equations plus L(q) - 1, 18 unknowns; msolve computes
a Groebner basis over GF(p).

Outcomes (each at one (p, net)):
- Groebner basis {1} at a random net: no balanced solution at that split point over GF(p)-bar (MOD p). With a net defined
  over QQ with this reduction (lift the random net to integers), a solution over QQbar would reduce to one mod p after
  rescaling (weighted-projective, ARG), so the set is empty at that QQ-point too, except if p is a bad prime for the
  point -- ARG; then by D-PENCIL-REDUCTION-TO-W (e) (semicontinuity, paper) the balanced regime is empty at a general
  pencil-type point. Two primes and two nets wanted. This would leave of O-PENCIL-REGIME only the special points of D.
- Groebner basis != {1} at a random net: balanced solutions exist at a general split point (MOD p); get the dimension
  and degree; each is only the leading term of a possible extra branch, to be tested at higher order (this is where the
  third-order formula of O-THIRD-ORDER-PERIOD-FORMULA would enter). Not a new component by itself.
- msolve does not finish (time limit 40 min per run): no conclusion; record the time and the matrix sizes reached.
Controls. (c1) Planted: the net hbar = (v0^3, random, random) has v0^4 = 0 in R_h, so tau = alpha v0, q = c v0^2 solve
the system (D-PENCIL-REDUCTION-TO-W (f)); msolve must return a basis != {1}. (c2) The system with L(q) - 1 replaced by
L(tau) - 1 and q = 0 imposed has solutions (q = 0 kills all equations): basis != {1}. (c3) Equation count and the
Hilbert function 1,3,6,7,6,3,1 of R_h are printed and checked.

## Outcome (30 Nov 2026)

- c2 (q = 0, L(tau) = 1): basis != {1} (s1, p = 32003). As expected.
- Sub-case tau = 0 (added before running it; then (B) holds automatically and (A) is eps_a(q) = 0 in (R_h)_4, 12 quadrics
  in the 12 q-coordinates): basis {1} at three random nets (s1/32003, s2/31991, s3/32003), and != {1} for the planted net
  (v0^3, ., .) at each. So: no balanced solution with tau = 0 at those split points (MOD p).
- Full system (tau free): NO CONCLUSION. c1 (planted, positive-dimensional solution set) was killed by the memory limit
  after 872 s (msolve at 5.9 GB). The random-net test ran to Groebner degree 7 (matrix 83477 x 257177, 362 s) and died at
  degree 8 under a 4.5 GB cap (exit 139, 420 s). Degree of regularity expected about 19 (N-LOW-DEGREE-CERTIFICATES-PENCIL):
  out of reach on 2 cores / 7 GB. Needs a bigger machine, or a reduction (rank-one tau separately; elimination of tau via
  the linear system M(q) tau = 0 coming from the t-derivatives).

## Addendum (12 Dec 2026, before running): the rank-one sub-case
tau_1, tau_2 linearly dependent: tau = (alpha_1 l, alpha_2 l), l in (R_h)_1. Two charts cover it: tau = (l, s l)
(mode rankone; unknowns l, s, q: 16) and tau = (0, l) (mode rankone0; 15 unknowns). Equations: the 18 of the system plus
L(q) = 1. (tau = 0, i.e. l = 0, is included and already excluded.)
Outcomes at a random net: basis {1} in both charts -> no balanced solution with rank-one tau there (MOD p); basis != {1} ->
rank-one balanced solutions exist (then dimension, degree, and the higher-order test). No finish within the memory /
time cap (3 GB, 40 min) -> no conclusion. Control: the planted net must give basis != {1} in the chart rankone (tau =
alpha v0 with alpha = (1, s), q = c v0^2).
Together with tau = 0 this would leave only rank-two tau, where GL3-equivariance allows tau = (v0, v1) after moving the
net (dimension count: such nets would need to form a family of dimension >= 15 in the 21-dimensional space of nets).
Outcome of the addendum (12 Dec 2026): NO CONCLUSION. Chart rankone0 (15 unknowns) reached Groebner degree 7 (matrix
59022 x 78023 in its second step) and died under the 3 GB cap after 230 s (exit 139). The 16-unknown chart and the planted
control were not run (they can only be larger). msolve F4 on these systems does not fit this machine.
