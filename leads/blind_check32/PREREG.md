# Blind check 32: pre-registration (written before any computation)

Claude (AI) for Timothy Seifert, 13 Dec 2026. Not reviewed by a person. Nothing here is a proof or disproof of the
Hodge conjecture. Labels: EXACT / MOD p / ARG / OPEN.

Independence: read only leads/w_turns/PREREG.md, registry entries D-TANGENT-OF-W-TURNS, D-CUBIC-SIXFOLD-DETC,
D-ALL-ORDER-PERIOD-FORMULA, and blind_check30 (res30.m2, c1_fermat.m2, REPORT.md). Not opened/run: w_turns/*.m2,
w_turns/*.log, ci_periods/*. Residues: res30.m2 (blind check 30's own code); no package residue functions.

Setting. P^7, x0..x7, F = f M h^T + x7 s, f = (x1,x2,x3), h = (x4,x5,x6), M random linear 3x3, s random quadric.
x0-coefficient matrix C of M: random rank 2 (points of D, two seeds) or random rank 3 (control). Smoothness of F
asserted. P1: phi = (x1,x2,x3,x7), psi = (Mh, s); P2: phi = (x4,x5,x6,x7), psi = (fM, s). k = 3, d = 3.
L_i(T)_Q = R^(i)_0(Q T); L_t = L_1 + t L_2; R^t_m = R^(1)_m + t R^(2)_m.
Expansion of sum_j c_j R^t_(j-1)(Q H^j), H = e T1 + e^2 T2 + ...: order 1 -L_t(T1); order 2 -L_t(T2) + c2 R1(Q T1^2);
order 3 -L_t(T3) + 2 c2 R1(Q T1 T2) + c3 R2(Q T1^3). kappa_t = left kernel vector of L_t (8 x 120).
Hess_t(T1) = kappa_t(R^t_1(Q T1^2)); ob3 as in the task.

Normalisation of kappa_t: kappa_t corresponds to a linear form Q_t = sum kappa_Q x_Q with R^t_0(Q_t T) = 0 for all T.
(N1) kappa_t(v*) = 1 for a fixed random v* in K^8 (t-independent rule). If the direction of Q_t turns out not to
depend on t, also (N2): Q_t scaled to one fixed linear form (then kappa_t is literally t-independent and the scalar
r(t) in psi_t = r(t) psi is meaningful). All proportionality and ratio statements are scale-free and reported as such.

Checks at each point, t in {2, -1, 3, 1/2, -2, 5/3} (plus t = 1 as a side note):
 0. dims: codim T V = 8, rank L_t = 7, rank L_1, L_2; alpha, beta found with L1(alpha) = L2(beta) != 0.
 1. Hessian: Hess_t = 0 on random T1 in ker L_t (D points); control: Hess_t(e_t) != 0 and Hess vanishes on T V
    directions (Hess_t(w + s e_t) = s^2 * const).
 2. ob3(w + s e_t), s in 5 values (cubic interpolation + 1 consistency point), 4 random w in T V:
    s^0 and s^1 coefficients 0; s^3 coefficient a3(t) independent of w and nonzero; s^2 = psi_t(w).
 3. psi_t proportional to psi_2 across t (on the 4 w's plus check that psi is not zero); r(t) = psi_t(w0)/psi_2(w0)
    reported in N1 (and N2 if available) and compared with t(t-1)/2.
 4. a3(t)/a2(t), a2(t) = psi_t(w0): fit affine through two t values, test on the other four (scale-free).
    Then the adapted alpha', beta' (A, B from the fit, w* with psi(w*) = 1): recompute ob3 along e'_t at all t:
    s^3 coefficient must be 0.
 5. T D = ker psi (independent check): T D contains the span of {f dM h^T + x7 ds : tr(adj(C) dC0) = 0} + J(F)_3
    (moving inside D with fixed planes, plus coordinate changes). Expect that span to be 111-dimensional inside T V;
    test psi = 0 on 3 random elements of it and psi != 0 on one element with tr(adj C dC0) != 0.
Outcomes: all of 1-5 hold -> claim CONFIRMED (MOD p) at the points tested. Any failure -> record exactly what.
Interpretation question (ARG): the affine-tilt condition is equivalent to existence of representatives alpha', beta'
modulo T V with zero s^3 term for all t, because changing (alpha, beta) by (u, u') in T V changes the s^3 coefficient
by r(t) (psi(u') - t psi(u)), an affine function of t times r(t); scale-free because a3 and a2 scale alike with kappa_t.
