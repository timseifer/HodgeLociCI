# t6: do the products P*G1^2 reach the socle of the Jacobian ring? (12 Dec 2026)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed.
DEVIATION FROM THE RULES, recorded honestly: this file was written AFTER the runs of t6_socle_ts.py (two earlier attempts
with t6_socle_reach.m2, general F, were stopped before giving output). The outcome table below is the one the derivation
makes obvious; it was not committed to in advance.

Why. Blind check 28 found that the t4/t5 transport identity (B2) is an unconditional residue identity (PROVED (AI,
unreviewed) there; the coordinating agent derived the same identity independently), so t5's agreement is a code check,
not evidence about periods. As a derivation it gives, assuming (a) the period of P Omega / F_e^(k+1) over the transported
class [Y_e] is kappa * Res[P / (phi + e a, psi + e b)] with kappa independent of e (Lemma 2.1(1) of note 3 at F_e) and
(b) I_1 = kappa/(k+1) R_1 in degree t + d (Lemma 2.1(3)):  I_2(P G1^2) = kappa k!/(k+2)! R_2(P G1^2) for all P, a, b.
Griffiths-Dwork plus B1 give the same equality on J in degree t + 2d. For (k, d) = (3, 4), t + 2d = 16 = socle degree
and (R/J)_16 is 1-dimensional, so the formula I_2 = kappa k!/(k+2)! R_2 holds in all of degree 16 iff some P*G1^2 is not
in J.

Test. F = sum_nu (x_nu^4 + x_nu y_nu^3) (smooth, Thom-Sebastiani, contains Y = {x = 0}); socle functional L = product of
the block functionals; random dense P, a_nu, b_nu; MOD 32003 and 31991. "L(P G1^2) != 0 for some instance" is an open
condition (L is a polynomial over ZZ in the coefficients of P, a, b; a value nonzero mod p shows it is a nonzero
polynomial), so one such instance shows it for general (P, a, b) at this F, and then for general F containing a 3-plane.
Outcomes: L != 0 for some test -> socle reached, the formula holds in degree 16 (PROVED (AI, unreviewed) modulo (a), (b)
and the LIT behind B1/B2); L = 0 in all tests -> the socle number is NOT fixed by transport; record.
Controls: L(random * dF/dx) = 0, L(socle monomial) = 1.

## Outcome
Controls pass. L(P G1^2) != 0 in 3/3 tests at each prime (32003 seed 1, 31991 seed 2; about 30 s each). Socle reached.
