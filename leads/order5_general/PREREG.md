# Pre-registration: the eightfold order-5 law away from the Fermat point (16 Dec 2026)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Written before any computation of this test.

**Background.** D-X1-ORDER5-FORMULA (EXACT, Fermat point X1 only): along one first-order direction T_1, the order-5
obstruction of [P1] + lambda [P2] (two 4-planes meeting in a line on the Fermat cubic eightfold) is
(8/9)(1 + z)(lambda - 1)(lambda + 1)^2 / lambda^3: a DOUBLE zero at lambda = -1 and a simple zero at lambda_0 = 1.
D-CUBIC-EIGHTFOLD-INVARIANT (note 1, Theorem C): the order-2 Hessian on the excess line is proportional to
((lambda - 1)/lambda) D(L); where D != 0 the excess dies at order 2, so higher-order behaviour lives where D = 0 (X1
has D = 0). Question: is the double zero at lambda = -1 a property of the Fermat point, or of the geometry? This is
the eightfold analogue of the tenfold lead's "is lambda = -1 special only at Fermat" (O-TENFOLD-CONE-LEAD, TS-T6).

**Tool.** leads/ci_periods/ciPeriods.m2 (D-ALL-ORDER-PERIOD-FORMULA: period series of combinations of
complete-intersection cycles at ANY point from Grothendieck residues; validated on the X1 certificate, v1). New: a
linear solver that extends an arc order by order (c_m = L(T_m) + c_m(T_1..T_(m-1), 0); solvable iff the known part
lies in the image of L on the relevant equations; for an obstruction, the value on a functional vanishing on im L).

**Test points.** (TS) X = x6^3 + x7^3 + c(y), y = the other 8 variables, c a random cubic in y containing two
3-planes Q1, Q2 meeting in a point (P_i = Q_i joined with {x6 = z x7}; X1 is the case c = Fermat). MOD p with p = 1
mod 6 (z a primitive 6th root of unity in ZZ/p): 31981 and 32029; two random c (seeds) at each prime.

**Steps.**
0. Excess at X for lambda in {-1, 2, 1, 3, 1/2}: e = dim ker L_lambda - dim T V (both MOD p). Order-2 Hessian on the
   excess (is D = 0 at X?).
1. If e > 0 and D = 0: for a random excess direction T_1 (and the TS-analogue of the Fermat T_1 if one is evident),
   extend to order 5 (order 6 if under ~30 min per run) for lambda in {-1, 2, 1, 3, 1/2, -2, 5/3}; record the first
   obstructed order. For one fixed arc path with the obstruction at order 5, fit the obstruction value as a rational
   function of lambda (>= 7 values) and read off the zero orders at lambda = -1 and lambda = 1.

**Outcomes and meaning.**
- A. LAW PERSISTS: at the TS points the order-5 obstruction has a double zero at lambda = -1 and a simple zero at 1
  (same shape as at X1), at both primes and both seeds -> the lambda = -1 specialness of the eightfold is not a
  property of the Fermat point (MOD p; supports the geometric reading also suggested for tenfolds by TS-T6).
- B. FERMAT ONLY: the obstruction has no zero, or only a simple zero, at lambda = -1 at the TS points -> the double
  zero is a Fermat-point coincidence.
- C. NOT APPLICABLE: e = 0, or D != 0 (excess dies at order 2 for all lambda != 1) at the TS points -> record; the
  test then needs other points with D = 0 (not attempted here unless cheap).
- D. NON-DISCRIMINATING: every lambda extends through order 5 (or 6) -> record the order reached.
- Mixed (seeds or primes disagree) -> UNRESOLVED, report.

**Controls.** (c0) with c = Fermat (X = X1) and the certificate's T_1: orders 1-4 vanish, order 5 is proportional to
the certificate (v1), and the lambda-fit reproduces (lambda - 1)(lambda + 1)^2 / lambda^3; (c1) lambda = 1 is never
obstructed by the order-5 law's factor (it may die for other reasons: report); (c2) a direction in T V has all
coefficients zero to the order computed.

**Labels.** MOD p; the period formula is PAPER_ARGUMENT_AI (D-ALL-ORDER-PERIOD-FORMULA); one short blind check of
the headline number before the registry entry.
