# Pre-registration 2: the eightfold order-5 law at NON-Fermat points with D = 0 (16 Dec 2026)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Written before any computation of this test, after
PREREG.md returned outcome C (at generic Thom-Sebastiani points D != 0, the excess dies at order 2 for lambda != 1).

**Question (unchanged).** Is the double zero at lambda = -1 of the order-5 obstruction (D-X1-ORDER5-FORMULA, Fermat
point X1) a property of the Fermat point or of the geometry? Only points with D = 0 can answer it.

**Test points.** Smooth cubic eightfolds X containing two 4-planes P1, P2 meeting in a line, in the normal form of
note 1 / D-CUBIC-EIGHTFOLD-INVARIANT (F = f^T M h + sum p s; C(y) = the 3 x 3 matrix of linear forms on the line,
s = the two quadrics on the line), chosen with D = 0: det C(y) vanishes identically on the line AND all 2 x 2 minors
of C(y) lie in the span of s restricted to the line. Step A constructs such points: (A1) derive the normal form and
the D = 0 conditions concretely (ARG, from papers/paper1.tex Theorem C and the registry entry); (A2) pick random
data satisfying D = 0 (if D = 0 forces a cone/TS-type or Fermat-type structure, record that: it is a finding);
(A3) check X smooth (at least along P1 u P2 and at random points; full smoothness if cheap) and NOT the Fermat point
(and not projectively equivalent to it: e.g. compare a cheap invariant such as the number of Eckardt-type points or
the Hessian rank stratification). Two points at each of p = 31981 and 32029.

**Steps.** B: excess e and the order-2 Hessian on the excess (must vanish: confirms D = 0 numerically). C: arcs along
the excess direction (T_1 = excess vector + whatever T V component the solver needs) to order 5 (6 if cheap) for
lambda in {-1, 2, 1, 3, 1/2, -2, 5/3, 5, -3, 1/3}; first obstructed order; for one fixed path with the obstruction at
order 5, fit the order-5 value as a rational function of lambda (>= 10 values) and read off the zero orders at -1
and 1. Tools: leads/order5_general/o5engine.m2, o5arc.m2 (validated in PREREG.md's run; reuse the c0 regression).

**Outcomes and meaning.**
- A'. LAW PERSISTS: double zero at -1, simple zero at 1 (same shape as X1), all points and both primes -> the lambda
  = -1 specialness of the eightfold is geometric along the D = 0 locus, not a Fermat coincidence (MOD p).
- B'. FERMAT ONLY: at the D = 0 non-Fermat points the factor has a simple or no zero at -1 -> the double zero is a
  property of the Fermat point.
- C'. NO SUCH POINTS: D = 0 forces singularity, or forces the Fermat point up to projective equivalence -> record
  (then the double zero is a statement about X1 alone).
- D'. NON-DISCRIMINATING: all lambda survive through the order reached, or the obstruction appears at a different
  order for all lambda alike -> record the orders.
- Mixed -> UNRESOLVED.

**Controls.** c0 regression at X1 (solver reproduces the registered law); lambda = 1 behaviour; a T V direction
extends at all orders; at a D != 0 point (from PREREG.md) the Hessian is nonzero (negative control for step B).

**Labels.** MOD p; period formula PAPER_ARGUMENT_AI; Theorem C PROVED_AI_UNREVIEWED. One short blind check of the
headline before any registry entry.

## NOTE added 17 Dec 2026 (agent O5D), after control c0 with the extended solver. Outcome definitions unchanged.

At X1 the order-5 law of D-X1-ORDER5-FORMULA holds for a FIXED T_1 (the certificate's). If the T V part of T_1 is
also free (solver d0/o5arc2.m2), lambda = 2 and 3 extend through order 5 at X1. The arcs were checked independently
with ciPeriodSeries; see RESULTS2.md. So "one fixed path with the obstruction at order 5" in step C has to mean a
fixed T_1 = tau(lambda) + w0, with only T_2, T_3, ... free (the old o5arc.m2 mode). A free T_1 can remove the
obstruction. No step-C fit had been computed when this note was written.
