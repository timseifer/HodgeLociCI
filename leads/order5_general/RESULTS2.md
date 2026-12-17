# Results 2: the eightfold order-5 law at non-Fermat points with D = 0 (PREREG2.md, steps A, B, C)

Agent O5D (Claude Opus 5.5) for Timothy Seifert, 16-17 Dec 2026. AI-written, unreviewed. All numbers MOD p
(p = 31981, and 32029 where stated). The period formula is PAPER_ARGUMENT_AI (D-ALL-ORDER-PERIOD-FORMULA). Theorem C is
PROVED_AI_UNREVIEWED (D-CUBIC-EIGHTFOLD-INVARIANT). No blind check has been made yet. PREREG2.md: outcome
definitions unchanged. A dated NOTE was appended on 17 Dec, before any step-C fit; it concerns the meaning of
"fixed path".

## Verdict: UNRESOLVED (incomplete; budget). Not A', B', C' or D'.

- Step A is complete: smooth, non-Fermat D = 0 points exist at both primes, so the outcome is not C'.
- Step B is done at 1 of the 4 D = 0 points (p = 31981, seed 1): D = 0 is confirmed numerically.
- Step C was run at that one point for lambda = 2 and -1 only. The cost is about 30-50 min per lambda through
  order 4, and order 5 is more (estimate below). With so little step-C data the outcome cannot be decided.
- The partial data do not fit any single pre-registered outcome:
  - lambda = 2 is obstructed at ORDER 4 (modulo linear variations, with the T V part of T_1 free);
  - lambda = -1 extends through order 4 (order 5 not run).

  This is a different order from X1 (order 5), and it is not "all lambda alike". So it is neither D' nor
  A'/B' as defined.

## Priority check (coordinator, 17 Dec): is "X1 lambda = 2 ok through order 5" with o5arc2 a bug?

Decision: **neither (a) nor (b).** It is not a nonlinear effect and not a solver bug. The extended solver
changes the T V part of T_1, and with the new T_1 a genuine order-5 arc exists. It has the same excess
component and is independently verified. D-X1-ORDER5-FORMULA is stated for the one fixed T_1 (its claim (c)
quantifies over T_2..T_5 only), so this does not contradict it. It does change its meaning: at X1, for lambda = 2
and 3, the excess direction itself is not obstructed through order 5. Only the particular T_1 is. MOD p, p = 31981.

Evidence (d0/x1_verify.m2; logs d0/x1_verify_p31981_lam2.log and _lam3.log; arcs d0/x1_arc_p31981_lam{2,3}.txt):

0. Consistency. o5arc2 with the T_1 freedom switched off reproduces the old o5arc result exactly:
   - lambda = 2: obstructed at order 5, LamC.K_5 = -2333 (= ../c0_fermat_p31981.out), and LamC annihilates the
     variations;
   - lambda = 3: -8117, the same as the old value.
1. The arc found with the T V part of T_1 free has all Lam.K_n = 0 for n = 2..5. T_5 is solved from L T_5 = K_5.
   The arc is short. For lambda = 2:
   - T_1 has 9 terms;
   - T_2 = 0;
   - T_3 = 5554 x0x1x3 - 7653 x0x2x4;
   - T_4 has 5 terms;
   - T_5 = 0.
2. Degeneracy checks (both lambda):
   - T_1 changed, and the change lies in T V. The excess component is unchanged: L1 T_1 equals L1 of the
     certificate T_1.
   - The new T_1 is not in T V: L1 T_1 != 0 and L2 T_1 != 0, while L_lambda T_1 = 0.
   - Each cycle alone has 12 nonzero first-order period functions. So the arc does not lie in V (both planes do not
     persist); only the combination [P1] + lambda [P2] stays Hodge.
   - Starting the fixed-T_1 solver from the new T_1 also gives "ok to 5". LamC.K_5 = 0 on the found arc.
3. Independent check with the slow engine leads/ci_periods/ciPeriods.m2. ciPeriodSeries of [P1] + lambda [P2]
   along the whole truncated arc T_1..T_5: all 45 period functions vanish at orders 1, 2, 3, 4 and 5, for
   lambda = 2 and for lambda = 3.
4. Reading (ARG, not checked further). The found arcs contain no monomial with x6 or x7, so F0 + H stays of the
   form x6^3 + x7^3 + c(y). These are cone-type (Thom-Sebastiani) deformations of X1. This fits
   D-LAMBDA2-CONE-TYPE (PAPER_ARGUMENT_AI): the cone-type family CT_lambda lies in the Hodge locus and passes
   through X1. The certificate's kappa has x6 terms; the solver replaced it by a T V correction without them.
   Consequence: the lambda-law (lambda - 1)(lambda + 1)^2 / lambda^3 is a property of the T_1 family
   tau_* + kappa. It is not a statement that lambda != +-1 is obstructed in the excess direction at X1.
   Suggested registry action (for the coordinator): add this to not_established / conditions of
   D-X1-ORDER5-FORMULA. A blind check comes first.

## Table

| point | prime | seed | step | lambda | result |
| --- | --- | --- | --- | --- | --- |
| d0 (D = 0) | 31981 | 1 | A | - | det C = 0; minors in span(x8^2, x9^2); smooth; Hessian plane section a smooth irreducible degree-10 curve (not Fermat-equivalent) |
| d0 | 31981 | 2 | A | - | same |
| d0 | 32029 | 1 | A | - | same |
| d0 | 32029 | 2 | A | - | same |
| d0 | 31981 | 1 | B | -1, 2, 1, 3, 1/2 | e = 1; dim T V = 200; Hessian(tau,tau), cross(tau, T V) and a T V x T V sample all 0 mod im L (D = 0 confirmed) |
| d0 | 31981 | 2; 32029 | 1, 2 | B | - | not run (budget) |
| d0 | 31981 | 1 | C | 2 | order 2 direct; order 3 after 1 Newton step (T V part of T_1 used); order 4 OBSTRUCTED modulo linear variations (dim V_4 mod im L = 7, 19 functionals) |
| d0 | 31981 | 1 | C | -1 | orders 2, 3, 4 solvable (order 4 after 1 Newton step); order 5 not finished (run stopped) |
| d0 | 31981 | 1 | C | other 8 values | not run |
| X1 | 31981 | - | c0 (o5arc2, T_1 fixed) | 2, 3 | obstructed at 5, the same values as the registered law |
| X1 | 31981 | - | c0 (o5arc2, T V part of T_1 free) | 2, 3 | ok through 5, verified by ciPeriodSeries |
| X1 | 31981 | - | c0 (o5arc2, free) | -1, -2 (out file), 1 | ok through 5 (not independently verified) |

Control results:
- Negative control at the same-layout D != 0 point (d0gen, p = 31981, seed 1; stepB_d0gen log): Hessian on the
  excess is nonzero, rank 1, for lambda = -1, 2, 3, 1/2, and zero at lambda = 1. This confirms both the
  orientation (lambda_0 = +1) and that step B detects D != 0.
- Non-Fermat control: at Fermat the Hessian plane section is 10 lines with a singular scheme of degree 45
  (stepA_fermat log).
- T V direction control (c2): not rerun here (see RESULTS.md).
- lambda = 1 control at d0: not run.

## Construction (step A; ARG plus MOD p checks)

Normal form (note 1, eq. Ccoords), with x_I1 = (x0,x1,x2), x_I2 = (x3,x4,x5), x_N = (x6,x7), y = (x8,x9):

    F = x6 Q6 + x7 Q7 + sum x_i x_(3+j) l_ij

Here Q6|line = x8^2 and Q7|line = x9^2. This is WLOG in char != 2: a base-point-free pencil of binary quadrics has
two distinct double members.

D = 0 is imposed by taking the main component of D-CUBIC-EIGHTFOLD-INVARIANT:
- C = [[B, 0], [0, 0]], with B a random 2x2 pencil whose determinant has no x8 x9 term (one linear condition);
- everything else (the off-line parts of Q_a and l_ij) is random.

D = 0 does not force singularity, and in these checks it does not force Fermat type. "Not projectively
equivalent to Fermat" is shown by the Hessian covariant (MOD p; via the char-p covariance of the Hessian, ARG).
Not checked: whether these points are cone/Thom-Sebastiani type.

## Cost and estimate

Time spent: about 2.5 agent-hours.

At a general D = 0 point the engine is about 5x slower than at TS points (dense Q6, Q7). Step-C run times at
d0 p31981 s1:
- order 4 with the T_1 freedom: about 28 min (lambda = 2) and 46 min (lambda = -1);
- order 5: estimated 1-2 h per lambda.

Full PREREG2 step C (10 lambdas x 4 points) would take about 40-80 single-core hours. Not feasible without
speeding up the residue evaluation (o5PairQ normal forms) or reducing the design. Options:
- fixed-T_1 mode only;
- fewer lambdas at the second prime;
- fit the order-4 value in lambda, which would need a new pre-registration.

Steps B at the other 3 points: about 10 min each.

## Files

All under leads/order5_general/d0/:
- d0point.m2
- stepA.m2 + stepA_*.log
- stepB.m2 + stepB_d0_p31981_s1.log, stepB_d0gen_p31981_s1.log
- hess_shape_d0.m2 (written, not run)
- o5arc2.m2 (extended solver)
- stepC.m2 + stepC_d0_p31981_s1_try.log, stepC_d0_p31981_s1_N5.out, stepC_fermat_p31981.log,
  stepC_fermat_p31981_s0_N5.out
- c0new.m2 + c0new_p31981.log, c0new_fermat_p31981.out
- x1_verify.m2 + x1_verify_p31981_lam{2,3}.log, x1_arc_p31981_lam{2,3}.txt

Also the NOTE appended to ../PREREG2.md.
