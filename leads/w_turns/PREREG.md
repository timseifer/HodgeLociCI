# Does the tangent of W_lambda turn with lambda at a GENERAL point of D? (13 Dec 2026, written before any run)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Standard: MOD p evidence. Tool: leads/ci_periods
(D-ALL-ORDER-PERIOD-FORMULA). Registry: D-TANGENT-OF-W-TURNS (Fermat point of D only; "the same statement at a general
point of D (expected form: the s^3 coefficient is affine in lambda; not tested)"), D-CUBIC-SIXFOLD-DETC.

Setting: cubic sixfolds with 3-planes P1, P2 meeting in a point q; D = {det C = 0} inside V_Z. With L_i the
first-order map of [P_i] (Q in S_1, T in S_3: L_i(T)_Q = R^(i)_0(Q T)), T V = ker L_1 n ker L_2 (= T V_Z, codim 8),
alpha in T V_P2, beta in T V_P1 normalised by L_1(alpha) = L_2(beta), e_t = beta - t alpha (in ker L_t for every t).
At a point of D the Hessian vanishes on ker L_t, so the order-3 obstruction ob3(T1) = kappa_t . [c3 R2(Q T1^3) +
2 c2 R1(Q T1 T2p(T1))] (c_j = (-1)^j/j!, T2p = a right inverse of L_t applied to c2 R1(Q T1^2), kappa_t the cokernel
functional) is a well-defined cubic form C_t on ker L_t. Compute: C_t on T V (samples), C_t(w, w, e_t), the linear form
psi_t(w) = 3 C_t(w, e_t, e_t) on T V, and C_t(e_t, e_t, e_t), for t in {2, -1, 3, 1/2, -2, 5/3, 1}.
Validation (must pass first): the Fermat point of D-TANGENT-OF-W-TURNS: C_t = 0 on T V, C_t(w,w,e) = 0, the s^3 part
0, psi_t = t (t - 1) psi for one fixed psi; and at a non-D point (det C != 0) the Hessian does NOT vanish.
Outcomes at random points of D (two seeds, two primes):
- psi_t proportional to one fixed psi for all t -> T W_lambda does not turn at general points either (T D = ker psi).
- psi_t spanning a 2-dimensional space, affine in t (psi_t in span(psi', psi'')): the tangent hyperplane turns with
  lambda -> the registry's "expected form", now MOD p evidence.
- other (e.g. C_t nonzero on T V, s^3 term nonzero): record exactly what is nonzero and the t-dependence.

## Outcome (13 Dec 2026)
Validation (fermat, 31081): rank L_i = 4, codim T V = 8; Hessian 0; ob3(w0 + s e_t) = s^2 psi_t(w0) exactly (a0 = a1 =
a3 = 0); psi_t = t (t - 1) psi for all six t. PASS (reproduces D-TANGENT-OF-W-TURNS).
Control (randomNonD, 31081): Hessian(e_t, e_t) != 0 at every t (order-2 obstruction; ob3 undefined). PASS.
Random points of D (randomD 32003 seed 1, 31991 seed 2): Hessian 0 on the excess direction; a0 = a1 = 0;
psi_t = t (t - 1) psi for one fixed psi (rank of {psi_t} = 1, the t(t-1) ratio checked at all six t); a3(t) != 0; and
the tilt a3(t)/a2(t) is AFFINE in t (fit on t = 2, 3, confirmed at -1, 1/2, -2, 5/3) with nonzero slope at both points.
Reading: outcome "turns with lambda" in the original parametrisation; equivalently, with adapted representatives
alpha' = alpha - B w*, beta' = beta + A w* (w* in T V, psi(w*) = 1), T W_lambda = T D + <beta' - lambda alpha'> for all
lambda -- the Fermat statement holds at general points of D once alpha, beta are chosen suitably modulo T V.
(The cokernel functional kappa_t is normalised by Macaulay2's kernel routine. Scale-free: rank {psi_t} = 1 and the
ratio a3/a2, hence the affine tilt. The factor t(t-1) itself refers to that normalisation; it is the same pattern as
at the Fermat point, where the registry's statement uses its own normalisation.)
