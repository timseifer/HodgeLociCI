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

## Fit outcome (12 Dec 2026, Claude Opus 5.5; the scan itself is the earlier agent's, from 29 Nov, not independently rechecked)
fit_local.m2 = fit.m2 with local paths; logs fit_{kappa,wA,wB,wC}.log. 16 lambda values each (2,3,4,5,-2,-3,1/2,1/3,-1/2,3/2,
5/3,-3/2,7,-1,-5,2/3), all invariance checks true.
- kappa (validation): a (3,3) rational fit through all 16 points, numerator zeros at -1 (multiplicity 2) and 1 (multiplicity 1),
  denominator t^3; component 1 = (8/9)(1 + z)(t - 1)(t + 1)^2 / t^3: reproduces D-X1-ORDER5-FORMULA. PASS.
- wB (grade 1): outcome (i). Same factor (t - 1)(t + 1)^2 / t^3; component 1 = (8/3)(z - 2)(t - 1)(t + 1)^2 / t^3; the value
  vector is proportional, with a lambda-independent ratio, to the same fixed vector as for kappa ((z - 2)/(z + 1) = -(z + 1)/(2z - 1)).
- wA (grade 1, uses x8) and wC (grade 2): outcome (iii): identically 0 at all 16 points.
Labels: EXACT at each lambda (over QQ(zeta_6)); the rational functions are interpolations (degree (3,3) from 16 points, so 9
points of overdetermination), not identities in lambda. Reading (prereg (i)): the double zero at -1 is not specific to kappa
for the directions tested; wA, wC are unobstructed at order 5 at every tested lambda. Not yet: genall/gen1/gen0 random
combinations (whether the order-5 obstruction is linear in w is not checked here); an independent recomputation.
Addendum (12 Dec 2026, before running): the exact genall scan did not finish one lambda in 20 min; genall and gen1 are
run MOD 32029 (= 1 mod 6) at the same 16 lambda values, kappa first at that prime as validation (must give the
(t - 1)(t + 1)^2 / t^3 factor mod p). Same outcome table; labels MOD p.
MOD 32029 outcome (12 Dec 2026): kappa (16 points) gives (t - 1)(t + 1)^2 / t^3 (validation passes); genall (10 points,
2 spare) the same factor on a fixed vector different from kappa's (components 2 and 5 nonzero). STOPPED there: this
repeats what blind check C9 already found MOD p (D-X1-ORDER5-FORMULA, data: dense random T_1 in ker u, 24 lambda values,
factor lambda (lambda - 1)(lambda + 1)^2 up to normalisation) -- the do-not-repeat rule; gen1 was stopped after 9
points (not fitted; its partial output file was removed). New relative to the registry is only the exact per-direction information: wB same factor, wA and
wC identically 0 at 16 exact lambda values. Not blind-checked; not in the registry.
