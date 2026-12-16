# Results: the eightfold order-5 law away from the Fermat point (steps 0 and 1 of PREREG.md)

Agent O5G (Claude Opus 5.5) for Timothy Seifert, 16 Dec 2026. AI-written, unreviewed. All numbers MOD p
(p = 31981, 32029); the period formula used is PAPER_ARGUMENT_AI (D-ALL-ORDER-PERIOD-FORMULA).
PREREG.md was not changed (no correction was needed).

## Verdict: C (NOT APPLICABLE)

At all four TS points (two primes x two seeds) the excess is e = 1 for every lambda tested, and D != 0: the order-2
Hessian on the excess is nonzero modulo im L for every lambda != 1 (and zero at lambda = 1). By PREREG outcome C the
excess dies at order 2 for all lambda != 1, so the order-5 law cannot be tested at these points; step 1 (order-5
runs and the lambda-fit) is not applicable there. The four points agree, so this is not "mixed".
The Fermat control (c0) passes in full at both primes. Not attempted: other points with D = 0 (not cheap: they
would have to be found first, e.g. sixfolds Z in the second component W_lambda, cf. D-LAMBDA2-CONE-TYPE).

Reading (MOD p + ARG; nothing more): the double zero at lambda = -1 of D-X1-ORDER5-FORMULA was not tested at a general
TS point, because a general TS point is not a point where the order-2 invariant D vanishes: X1 (c = Fermat) is
special already at order 2. The Fermat-or-geometry question stays open and needs points with D = 0.

## Table

TS = x6^3 + x7^3 + c(y), c random in I(Q1) cap I(Q2) (o5point.m2); T_1 = tau(lambda) + w0, tau normalised in a fixed
complement of T V, w0 random in T V. "first obstructed order" = first order at which Lam.K_n != 0 modulo im L
and modulo the linear variations of earlier kernel choices (at order 2 there is no freedom).

| point | prime | seed | lambda | e | D = 0? | first obstructed order | fitted lambda-factor |
| --- | --- | --- | --- | --- | --- | --- | --- |
| TS | 31981 | 1 | -1, 2, 3, 1/2, -2, 5/3 | 1 | no (Hessian rank 1) | 2 | n/a (outcome C) |
| TS | 31981 | 1 | 1 | 1 | Hessian 0 at lambda = 1 | none through 5 (c1) | n/a |
| TS | 32029 | 2 | 1 | 1 | Hessian 0 at lambda = 1 | none through 4 (c1, run to 4) | n/a |
| TS | 31981 | 2 | -1, 2, 3, 1/2, -2, 5/3 | 1 | no | 2 | n/a |
| TS | 32029 | 1 | -1, 2, 3, 1/2, -2, 5/3 | 1 | no | 2 | n/a |
| TS | 32029 | 2 | -1, 2, 3, 1/2, -2, 5/3 | 1 | no | 2 | n/a |
| TS | 31981/2, 32029/1 | | 1 | 1 | Hessian 0 | not run beyond step 0 | n/a |
| X1 (c0) | 31981 | - | 2, 3, 1/2, -2, 5/3, 5, -3, 1/3, 4, 7, -1/2, 3/2 | 1 | yes | 5 | (lambda-1)(lambda+1)^2/lambda^3 |
| X1 (c0) | 31981 | - | -1, 1 | 1 | yes | none through 5 | zeros of the factor |
| X1 (c0) | 32029 | - | same 12 values | 1 | yes | 5 | (lambda-1)(lambda+1)^2/lambda^3 |
| X1 (c0) | 32029 | - | -1, 1 | 1 | yes | none through 5 | zeros of the factor |

Step 0 at every point: rank L1 = rank L2 = 10, dim T V = 200 (codim 20), rank L_lambda = 19, coker dim 26, e = 1 for
lambda in {-1, 2, 1, 3, 1/2} (logs step0_*.log); the excess direction is the same for all lambda up to T V
(tau(lambda) spans a 2-dimensional space, as at X1). Cross terms Hessian(tau, T V) vanish mod im L, and so does a
random T V x T V sample: on ker L the order-2 form is u^2 times the excess value, so every T_1 with nonzero excess
component is obstructed at order 2 at a TS point with lambda != 1.

Shape of the TS Hessian (hess_shape.m2; p = 31981 seed 1 and p = 32029 seed 2; 8 values of lambda): with the
lambda-independent excess pair e_lambda = beta - lambda alpha (alpha in T V_P2, beta in T V_P1, L1 alpha = L2 beta) and
the 26 lambda-independent functionals annihilating im L1 + im L2, the Hessian vector equals lambda (lambda - 1) times
one fixed nonzero vector (rank 1), zero exactly at lambda = 1 among the tested values. This is the shape predicted
by Theorem C of note 1 (D-CUBIC-EIGHTFOLD-INVARIANT: factor (lambda - 1)/lambda times D(L), u scaling with lambda),
now with D != 0. MOD p.

## Controls

- (c0) X1, certificate T_1 (c0_fermat.m2, c0_fermat_p*.log/.out, c0_fit_p*.log). PASS at both primes.
  - The new engine on the certificate's own arc: c_2, c_3, c_4 = 0; c_5 equals the certificate's c_5 times one
    constant (15 nonzero entries); the certificate functional on it gives the certificate value exactly.
  - The solver from T_1 = tau_*(2) + kappa (equal to the certificate's T_1) finds its own T_2..T_4: orders 2, 3
    solvable directly, order 4 after one correction of the kernel choice, order 5 obstructed modulo all linear
    variations (7-dimensional variation space mod im L, 19 invariant functionals, as in the 29 Nov engine). The
    certificate functional annihilates the variation space and gives exactly the certificate value on this
    different path: claim (c) of D-X1-ORDER5-FORMULA reproduced at lambda = 2.
  - Fit over 12 lambda values (not -1, 1): value x lambda^3 / ((lambda - 1)(lambda + 1)^2) is one constant at each
    prime; blind rational fit: numerator degree 3 with zeros of order 2 at -1 and 1 at +1, denominator lambda^3,
    5 spare points. At lambda = -1 and 1 the arc extends through order 5.
- (c1) lambda = 1 at TS: Hessian zero at all four points (step 0). Solver with T_1 = tau(1) + w0: orders 2-5 all
  solvable directly at p = 31981 seed 1 (640 s), orders 2-4 at p = 32029 seed 2 (run to order 4 only). lambda = 1
  is not obstructed through the orders computed. PASS (says nothing about the order-5 law, which is not testable
  here).
- (c2) a direction w0 in T V at TS (p = 31981 seed 1, lambda = 2 and -1): all orders 1-5 solvable, with the joint
  particular solution (an arc in V). PASS.

## Engine and solver (new code)

- o5engine.m2: residues R_m evaluated in the Artinian quotient rings S/(phi^(a+1), psi^(a+1)) (one per exponent
  pattern, cached, lambda-independent), so lambda enters as a coefficient. Agrees exactly with ciPeriodSeries
  through order 3 at a TS point (t0_engine_check.m2 ts 31981 1: 5 s against 553 s; its output was read from the
  terminal, no log file kept). Variation matrices M_1, M_2 checked
  exactly against K_3, K_4 (step0 logs).
- o5arc.m2: arc solver. T_i = particular solution + kernel choice; at order n, if the residual is not in im L, the
  linear variations of the earlier kernel choices (constrained to keep earlier orders solvable to first order) are
  used: if the residual lies in their span the choices are corrected exactly (rebuild), otherwise the order is
  "obstructed modulo linear variations" (functionals annihilating im L and the variation space). Not covered: the
  nonlinear dependence on the kernel choices (as in the 29 Nov engine); "obstructed" means modulo linear variations.
- Lesson recorded: at points with D != 0 the particular solution of L_lambda T = K can differ from a genuine arc in V
  by an excess component, which enters order 4 quadratically; exact Newton over F_p then does not terminate. The
  solver therefore uses the joint solution of both cycles' equations when it exists (o5SetJoint), and kernel
  choices in T V first.

## Labels

MOD p (two primes, two random c per prime) for all numbers; the period formula PAPER_ARGUMENT_AI; the reading
"D != 0 at a general TS point" is MOD p evidence at four random points, not a proof; "excess dies at order 2" for
lambda != 1 is the PREREG outcome-C reading (Theorem C, PROVED_AI_UNREVIEWED). No blind check yet: one is needed
before a registry entry (suggested headline to check: Hessian on the excess at one TS point is nonzero mod im L
and equals lambda (lambda - 1) times a fixed vector on e_lambda).

## Files

step0.m2 + step0_{ts,fermat}_p*_s*.log; c0_fermat.m2 + c0_fermat_p*.{log,out} + fit_c0.py + c0_fit_p*.log;
ts_arc.m2 + tsarc_table_p*_s*.log, tsarc_c2_p31981_s1.log, tsarc_c1_p31981_s1.log, tsarc_c1_p32029_s2_N4.log; hess_shape.m2 + hess_shape_p*.log;
o5engine.m2, o5arc.m2, o5point.m2, t0_engine_check.m2.

## Cost

About 3 agent-hours. Per lambda: X1 order-5 run with variations about 30 s; TS order-5 run without variations
about 8-11 min (the residue quotient rings are larger at general points). Order 6 at TS was not attempted (not
needed: outcome C).
