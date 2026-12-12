# Pre-registration: a third-order pointwise period formula (29 Nov 2026, night)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Registry: O-THIRD-ORDER-PERIOD-FORMULA (open);
D-POINTWISE-FORMULA (Lemma 2.1 of note 3), M-DUAL-NUMBER-AND-PADIC-SECOND-ORDER (route (c), Griffiths-Dwork).

Normalisation: Phi_m(P) = m! * integral of P Omega / F^(k+2+m) over the class of Y (Phi_0 = pi_Y, Phi_1 = phi_Y), so that
Griffiths-Dwork reads Phi_(m+1)(sum_i A_i dF/dx_i) = Phi_m(sum_i dA_i/dx_i) (route (c) for m = 0).
Known: Phi_0 = kappa R0, (k+1) Phi_1 = kappa R1 with R0 = Res[P/(phi, psi)], R1 = sum_nu Res[P/(.., phi_nu^2, psi_nu^2, ..)].
Ansatz (guess, from a Gaussian/Laplace heuristic): Phi_2 = kappa (alpha S_a + beta S_b), S_a = sum_nu Res[P/(pair nu cubed)],
S_b = sum_(nu < mu) Res[P/(pairs nu, mu squared)]; heuristic values: alpha : beta = 2 : 1, alpha = 2 / ((k+1)(k+2)).
Test: cubic sixfolds (k = 3, d = 3, Y = P^3 = {x_0 = .. = x_3 = 0}, F = sum x_nu psi_nu, psi random quadrics), MOD 32003 and
MOD 31991. There t + 2d = 10 is above the socle degree 8, so R_10 = 0 and Griffiths-Dwork determines Phi_2 completely
from Phi_1: the test is complete at the instance. Fit alpha, beta from about 20 random A (A_i of degree 8).
Sanity first: the same test one order lower (Phi_1 against Phi_0) must hold with the known formula.
Outcomes.
- One (alpha, beta) fits all A exactly, both primes: a third-order formula of this shape holds at the instance (MOD p).
  Then: test at a quartic sixfold (k = 3, d = 4: t + 2d = 16 = socle degree, so Griffiths-Dwork leaves one number free;
  check that on J the formula matches, and the socle value needs another route), and k = 1, 2.
- No fit: the shape is wrong (add asymmetric powers (phi^(a+1), psi^(b+1)) or products with Hessian-type factors).
- Fit only with alpha, beta depending on the instance: the formula is not universal in this form; record.

## Outcome of the first test, and a second test (written before t4)

t1/t2 (MOD 32003, 31991; k = 1, 2, 3; d = 3, 4; m up to 4): with R_m(P) = sum_(|a| = m) prod(a_nu!) Res[P/(phi_nu^(a_nu+1),
psi_nu^(a_nu+1))] the identity R_(m+1)(sum A_i dF/dx_i) = R_m(sum dA_i/dx_i) held in every test (the fit in t1 gave exactly
alpha : beta = 2 : 1). With Griffiths-Dwork for I_m(f) = integral of f Omega / F^(k+1+m) this means
I_m = kappa k!/(k+m)! R_m wherever Griffiths-Dwork determines I_m (degree t + m d above the socle degree sigma = (2k+2)(d-2)),
by induction from Lemma 2.1(3). At the Fermat point (t3) R_m agrees with the package's Fermat functional for m <= 3,
including degree 16 = sigma for the quartic sixfold (weak: the only free number there is the socle monomial, 0 on both sides).
Second test t4 (transport of the cycle, non-Fermat): F_e = sum (phi + e a)(psi + e b) = F + e G1 + e^2 G2. If the formula holds
in the socle degree, then the e^2 coefficient of Res[P/(phi + e a, psi + e b)] equals (1/2) R_2(P G1^2) - R_1(P G2), and the e^1
coefficient equals -R_1(P G1) (known). For the quartic sixfold P G1^2 has degree 16 = sigma: a genuine test of the free number.
Outcomes: equal for random F, a, b, P -> the formula holds in the socle degree at those instances (MOD p); unequal -> the formula
is wrong in the socle degree (and right above it), record.

## Addendum (30 Nov 2026, next agent): t5 = t4 with evaluation + interpolation (written before running t5)

t4 at (k, d) = (3, 4) timed out (the residue over frac(ZZ/p[e]) is too slow). t5 computes the same quantity differently:
r(e) = Res[P/(phi + e a, psi + e b)] is a rational function of e over ZZ/p; t5 evaluates it at e = c for N values c in ZZ/p
(each an ordinary residue over ZZ/p), reconstructs r exactly as num/den of minimal degree from all but 8 points, requires the
8 held-out points to match, and reads off the Taylor coefficients at e = 0. Same instance construction as t4 (same seed order).
Outcomes (per instance; two seeds, two primes):
- reconstruction fails or held-out points disagree -> no conclusion from that instance (raise N); never read as agreement.
- e^1 and e^2 coefficients equal -R_1(P G1) and (1/2) R_2(P G1^2) - R_1(P G2) for all P tested -> the formula holds in the
  socle degree 16 at that instance (MOD p).
- e^1 agrees, e^2 disagrees for some P with P G1^2 having nonzero socle part -> the formula is wrong in the socle degree (the
  free number is not given by R_2), consistent with it holding only above the socle; record as negative.
- e^1 disagrees -> a bug (e^1 is Lemma 2.1(3), known); fix before reading e^2.
Sanity: t5 on (k, d) = (1, 3) and (2, 3) must reproduce t4's agreement there.
