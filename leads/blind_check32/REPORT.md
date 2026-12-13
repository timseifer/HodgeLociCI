# Blind check 32: report

Claude (AI) for Timothy Seifert, 13 Dec 2026. Not reviewed by a person. Nothing here is a proof or disproof of the
Hodge conjecture. Labels: EXACT / MOD p / ARG / OPEN.

**Independence.** Read only: leads/w_turns/PREREG.md, the registry entries D-TANGENT-OF-W-TURNS, D-CUBIC-SIXFOLD-DETC,
D-ALL-ORDER-PERIOD-FORMULA, and blind_check30 (res30.m2, c1_fermat.m2, REPORT.md). Not opened or run: w_turns/*.m2,
w_turns/*.log, ci_periods/*. The residues come from blind check 30's res30.m2, and the rest is new code (bc32.m2). No
package functions were used. PREREG.md was written before any computation.

Files: PREREG.md, bc32.m2 (usage: `M2 --script bc32.m2 <p> <seed> <rankC> quick|full|td`), run.sh, and logs/.
- logs/full_101_p32003_main.log: point 1, main part. The T D part of that run crashed (a list bug).
- logs/td_101_p32003.log: point 1, T D part, run again after the fix.
- logs/full_202_p32009.log: point 2.
- logs/control_303_p32003.log: control.
- logs/quick_101.log: first quick run.

## Setting
- F = f M h^T + x7 s, where M has random linear entries. Its x0-coefficient C is random of rank 2 (seeds 101 and 202)
  or rank 3 (seed 303, the control). s is a random quadric.
- Smoothness of F is asserted.
- P1: phi = (x1, x2, x3, x7), psi = (Mh, s). P2: phi = (x4, x5, x6, x7), psi = (fM, s).
- Residues follow D-ALL-ORDER-PERIOD-FORMULA, with sequence order (phi_nu, psi_nu)_nu for both planes and weights a!.
- Order expansion of sum_j c_j R^t_(j-1)(Q H^j), with H = e T1 + e^2 T2 + ...:
  - order 1: -L_t(T1);
  - order 2: -L_t(T2) + c2 R1(Q T1^2);
  - order 3: -L_t(T3) + 2 c2 R1(Q T1 T2) + c3 R2(Q T1^3).
- T2p comes from `solve`, and an assert checks that it is an exact solution.
- ob3(w + s e_t) is interpolated at s = 0, 1, -1, 2. A fifth point, s = 3, checks that it is a cubic: 48/48 consistent.
- t runs over {2, -1, 3, 1/2, -2, 5/3}.

## Results (MOD p; p = 32003 at seed 101, p = 32009 at seed 202)
1. **First order (both points and the control).**
   - rank L1 = rank L2 = 4, rank(L1; L2) = 8, so T V has dimension 112 (codim 8).
   - dim T V_Pi = 116.
   - rank L_t = 7 for every t.
   - alpha and beta exist, and L1(alpha) = L2(beta) != 0. This vector is unique up to scale, because im L1 and im L2
     meet in a line.
2. **kappa_t is canonical and does not depend on t.**
   - For every t, including t = 1, the left kernel of L_t is spanned by Q = x7.
   - Reason (EXACT/ARG, trivial): x7 lies in both ideals (phi^(i)), so R^(i)_0(x7 T) = 0 identically, and rank 7 makes
     it the whole cokernel.
   - So I fixed kappa_t = x7 for all t. The normalisation question then goes away: the comparison across t is literal,
     not just scale-free.
3. **Hessian.** At both D points it is 0 on 2 random elements of ker L_t, for each t.
4. **Shape of ob3.** Along w + s e_t, with 4 random w in T V, at both points and all 6 t:
   - the s^0 and s^1 coefficients are 0;
   - the s^3 coefficient a3(t) does not depend on w and is nonzero.
5. **psi_t.** The 6x4 matrix [psi_t(w_i)] has rank 1.
   - With kappa = x7, psi_t(w0)/psi_2(w0) = t(t-1)/2 at all 6 t, at both points.
   - So psi_t = t(t-1) psi, with psi = psi_2/2.
6. **Affine ratio.** a3/a2 was fitted as A + B t from t = 2 and t = -1, then tested on the other 4 values of t.
   - All 4 match, at both points.
   - The slope is nonzero for the alpha and beta that were picked (B = 2736 at point 1, -2025 at point 2).
7. **Adapted representatives.** alpha' = alpha + B w0 and beta' = beta - A w0, using psi(w0) = 1 in the units of the
   fit. This is the task's alpha - B w*, beta + A w* with the opposite sign convention for (A, B).
   - With these, the s^3 coefficient of ob3 along w0 + s(beta' - t alpha') is 0 at all 6 t, at both points.
   - The s^2 coefficient is unchanged.
8. **T D = ker psi.** This is an independent check that does not go through ob3.
   - The span of f E h^T, x7 S_2 and J(F)_3 lies in T V and has dimension 112.
   - Requiring tr(adj(C) dC0) = 0 on the x0-part gives a 111-dimensional span. These directions stay in D: the planes
     are fixed, and J(F)_3 consists of coordinate changes.
   - psi_2 = 0 on 3 random elements of that 111-dimensional span.
   - psi_2 != 0 on the transversal element f (x0 adj(C)^T) h^T.
   - Result at both points: ker psi = T D. The ARG step is that T D is a hyperplane of T V.
9. **Control (det C != 0, seed 303).**
   - Hess(e_t, e_t) != 0 for all t != 1, and Hess(e_t, e_t) = t(t-1)/2 * Hess_2 exactly.
   - Hess(w, ·) = 0 for w in T V.
   - At t = 1, Hess = 0. This agrees with the special lambda = 1 of D-CUBIC-SIXFOLD-DETC and is a check of the relative
     sign of R^(1) and R^(2).

**Verdict: CONFIRMED (MOD p)** at two random points of D, two primes, and 6 values of t. The non-D control behaves as
expected.

## Critical assessment of the interpretation (ARG)
- **"Affine tilt" is equivalent to "the Fermat form with adapted alpha, beta".**
  - Given L1(alpha) = L2(beta) = v0 with v0 fixed, alpha and beta are determined modulo T V x T V, up to a common
    scale.
  - Replacing (alpha, beta) by (alpha + u, beta + u'), with u, u' in T V, changes a3(t) by t(t-1)(psi(u') - t psi(u)).
  - So a3/(t(t-1)) is affine in t for one choice if and only if it is affine for every choice, and some choice makes
    it 0.
  - The proviso: the s^0 and s^1 terms must vanish. They do (item 4).
- **"Nonzero slope" and "a3 != 0 (unlike Fermat)" are NOT invariants.**
  - Both depend on the representatives: u changes the slope and u' changes the intercept.
  - The adapted pair has A = B = 0 (item 7).
  - So the contrast with the Fermat point, where a3 = 0, is a contrast of choices, not of geometry. The registry
    already notes that at Fermat "the vanishing of the s^3 term depends on the choice of alpha, beta modulo T V".
  - What has invariant content: the s^0 and s^1 terms vanish; psi_t is proportional to one psi with factor t(t-1);
    and a3/a2 is affine. Together these mean there exist alpha' in T V_P2 and beta' in T V_P1, unique modulo T D (and
    common scale), with T W_t = T D + <beta' - t alpha'> for all t.
  - Equivalently, every T W_t lies in the fixed 113-dimensional space T D + <alpha', beta'> and moves linearly inside
    it.
- **Dependence on kappa_t scaling: none.**
  - a3 and a2 scale together, and so does any rescaling of the class.
  - Here kappa_t = x7 in any case, so even the factor t(t-1) is normalisation-free, given the class [P1] + t[P2] and the
    residue convention above.
- **Reading the leading form as the tangent of W_t: ARG.** The leading cubic on ker L_t is s^2 (psi_t(w) + s a3). Reading
  its linear factor as T W_t assumes the order-3 leading form describes the tangent cone (V_Z doubled, plus W_t smooth
  at the point). That is not checked here.
- **OPEN.**
  - Exact (characteristic 0) verification.
  - The identity in t: tested at 6 values, consistent with a3 being cubic in t.
  - Points of D with C of rank 1.
  - Whether T D + <alpha', beta'> has an intrinsic description.
