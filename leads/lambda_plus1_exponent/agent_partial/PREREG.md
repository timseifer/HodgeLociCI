# PREREG — O-EXPONENT-OF-LAMBDA-PLUS-1 (written before the scans below were run)

Setting: X1 (registry D-X1-ORDER5-FORMULA), class [P1] + lambda [P2], squarefree cubic slice (120 monomials),
T_1 = tau_*(lambda) + w with tau_* normalised by coefficient 1 at x2x4x8 (as T3), w in ker u (order-3 form) inside
T V = ker L1 cap ker L2 (lambda-independent, checked). Obstruction = the 19 functionals Lambda_i (fixed, lambda-independent,
annihilating L1, L2 and the linear variation of c_5 under all admissible changes of T_2, T_3, T_4), evaluated on c_5.

Validation first: w = kappa must reproduce (8/9)(1+z)(lambda-1)(lambda+1)^2/lambda^3 (up to a fixed vector).

Directions w (all lambda-independent, in ker u):
  wA = x0x6x8 + (1-z)x1x7x8 + (1-z)x2x7x8 - x3x7x8 - x4x7x8 + z x5x7x8   (grade 1 in x6,x7; uses x8; not kappa-like)
  wB = x0x1x6 + z x3x4x7 - z x2x5x7                                       (grade 1)
  wC = x0x6x7                                                             (grade 2)
  kapA = kappa + wA
  gen1 / gen0 / genall: random integer combinations of grade-1 / grade-0 (cone type) / all of ker u (MOD p if slow)

Possible outcomes and their meaning (per direction w):
  (i)  vector of values = (lambda+1)^2 * (lambda-1) * g(lambda) with g regular nonzero at -1 (same exponent 2):
       the double zero is not specific to kappa: evidence that it is a property of the pair / of the tau_* direction,
       for the directions tested only.
  (ii) exponent of (lambda+1) equal to 1, 0 or >= 3, or extra factors: the exponent is direction-dependent;
       the kappa value is then special to kappa.
  (iii) identically zero for all lambda: this w is unobstructed at order 5 for every lambda (with the normalisation);
       says nothing about the exponent; (expected possibly for grade 0 = cone-type, since cone-type arcs exist).
  (iv) order 4 not solvable / invariance checks fail for this w: the scalar is not defined; report, no conclusion.
  The exponent at lambda = -1 is only meaningful if the normalisations (tau_*(lambda), the functionals) are regular and
  nonzero at lambda = -1; this is checked separately (tau_* = a + b/lambda, functionals lambda-independent).
  Labels: exact runs over Q(zeta_6) are EXACT at each lambda; the rational function fitted from finitely many lambda
  values is EXACT-at-points + interpolation (degree bound verified on extra points), not a proof as identity in lambda.
