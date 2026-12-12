# Blind check 28: report

Written by Claude (AI) for Timothy Seifert, 30 Nov 2026. Not reviewed by a person. This concerns two residue identities and how the third-order period programme (../PREREG.md) uses them. Nothing here is a proof or disproof of the Hodge conjecture.

**Independence.** I read only ../PREREG.md, for the statements. I did not open or run anything else in leads/third_order/. I did not read the handoff note, and I did not use residueFunctional or grothendieckResidue. All the residue code is new, written in Singular 4.3.2 (res28.lib). I wrote PREREG.md in this folder before computing anything.

**Labels:** EXACT / MOD p / NUMERICAL / PROVED (AI, unreviewed) / ARG / LIT / OPEN.

## 0. Residue code and its checks (MOD p)

**Definition.** Res[P/g] = (prod deg g_i) * c(P)/c(det Jac g). Here c(.) is the coefficient of the unique standard monomial of degree sigma = sum deg g_i - n in the fully reduced normal form, taken modulo a reduced dp Groebner basis. This is the multiplicity normalisation, Res[Jac/g] = dim S/(g) (LIT: Griffiths-Harris ch. 5.1).

**Built-in assertions.** The code checks that vdim = prod deg, that there is exactly one standard monomial of degree sigma, and that NF(Jac) is a nonzero multiple of it. det Jac is computed modulo the ideal by a Laplace recursion over column subsets (`detMod`). Plain `det` of the 8x8 Jacobian was far too slow at (k,d) = (3,4).

**Sanity checks** (n0_sanity.sing, n0_sanity.log): all 40 pass, at both primes.
- Res[x^(a-1)/(c x^a)] = 1/c in one variable.
- Res[x^(a-1)/(x^a)] = 1 for a monomial complete intersection with n = 4.
- Transformation law Res[P/g] = Res[P det C/(Cg)] for random homogeneous C, with n = 4 and degrees (1,2,2,3) -> (2,2,3,3). All values are nonzero.
- The integration-by-parts identity (Lemma 2 below) on random data, with nonzero values.
- detMod equals det modulo the ideal.

**Sequence order** is (phi_0^., psi_0^., phi_1^., psi_1^., ...). Reordering consistently changes every residue by the same sign, so B1 and B2 do not depend on the order.

## 1. Claim B1: R_(m+1)(sum_i A_i dF/dx_i) = R_m(sum_i dA_i/dx_i)

### Computation: CONFIRMED (MOD p) at every tested instance

**Setup.** F is random (each psi_nu dense random of degree d-1), at p = 32003 and 31991. The vector field A is either:
- **dense:** random, used when dim S_deg <= 4000;
- **prodform:** each A_i is a sum of two products of random dense forms of degree <= 3. Normal forms are taken factor by factor. Such A span S_deg, so a nonzero linear functional vanishes on a random one with probability about 1/p.

**Controls:**
- (c1) set every weight prod a_nu! to 1, in both R_(m+1) and R_m;
- (c2) drop one term from R_(m+1).

Files: b1_core.sing, run_b1.sh, logs/b1_*.log, summary.txt.

| (k,d) | m (tests) | equal | LHS nonzero | c1 equal | c2 equal |
|---|---|---|---|---|---|
| (1,3) | m=0..4: 12 each | all | all | 12/12 at m=0; 0 for m>=1 | 0 |
| (1,4) | m=0..4: 12 each | all | all | 12/12 at m=0; 0 for m>=1 | 0 |
| (2,3) | m=0..4: 12 each | all | all | 12/12 at m=0; 0 for m>=1 | 0 |
| (2,4) | m=0..3: 12 each; m=4: 1 | all | all | 12/12 at m=0; 0 for m>=1 | 0 |
| (3,3) | m=0..3: 4 each; m=4: 3 | all | all | 4/4 at m=0; 0 for m>=1 | 0 |
| (3,4) | m=0..2: 2 each (p=32003 only) | all | all | 2/2 at m=0; 0 for m>=1 | 0 |

Totals: 269 tests, 269 equal, 269 nonzero.

**Reading the controls.**
- c2 was never equal.
- c1 is equal at m = 0, as expected: R_0 and R_1 have all weights 1, so c1 is not a control there. For every m >= 1, c1 was never equal.
- So the test discriminates, and the a! weights are forced.

**Gaps (time limits).**
- (3,4): m = 3 did not finish. The run was stopped during m = 3 (the session hit a rate limit), and the p = 31991 run never started.
- (2,4) m = 4: only 1 test (timeout).
- (3,3) m = 4: one run timed out after m = 3.

So for (3,4), B1 is CONFIRMED only for m <= 2 and one prime. For (3,4) at m >= 3 and at p = 31991 it was NOT CHECKED computationally. The proof below covers it.

**Discarded early variant.** I first used sparse random monomial A, which gave many 0 = 0 tests. That variant was too weak and I dropped it. Its logs are in logs/prelim/old_sparse/; all of its tests were also equal.

### Proof: PROVED (AI, unreviewed), over C, for every m >= 0, every k and every regular sequence (phi, psi)

**LIT ingredients** (Griffiths-Harris, *Principles*, ch. 5.1):
- For a regular sequence f whose only common zero is 0, the algebraic residue (normalised by Res[Jac f/f] = dim S/(f)) equals (2 pi i)^(-n) times the integral of Q dx/(f_1...f_n) over Gamma_f = {|f_j| = eps_j}.
- The residue vanishes on the ideal (f).
- The transformation law holds.

**Lemma 1 (cancellation).** For c >= 1:
Res[h g_j / (.., g_j^(c+1), ..)] = Res[h / (.., g_j^c, ..)].
This is the transformation law with C = diag(1, .., g_j, .., 1). If the j-th exponent would become 0, the residue is 0, because the numerator lies in the ideal.

**Lemma 2 (integration by parts).** For b in Z_(>=1)^n:
Res[d_i A / g^b] = sum_j b_j Res[A d_i g_j / g^(b+e_j)],
where g^b denotes the sequence (g_1^(b_1), .., g_n^(b_n)).

*Proof.* The sets {|g_j^(b_j)| = eps^(b_j)} and {|g_j| = eps} are the same cycle Gamma, with the same orientation. So every residue here is an integral over one compact cycle on which each g_j is nonzero. Take
eta = (-1)^(i-1) A dx_1 .. ^i .. dx_n / prod g_j^(b_j).
Then d eta = [d_i A / g^b - sum_j b_j A d_i g_j / (g_j g^b)] dx, and the integral of d eta over Gamma is 0 by Stokes. The identity was also checked MOD p in n0 (12 random cases, nonzero values).

**Proof of B1.**
1. Expand: d_i F = sum_nu (d_i phi_nu psi_nu + phi_nu d_i psi_nu). So
   R_(m+1)(sum_i A_i d_i F) = sum over |b| = m+1 of b! sum_i sum_nu Res[A_i (..) / S_b],
   where S_b = (phi_mu^(b_mu+1), psi_mu^(b_mu+1))_mu.
2. Terms with b_nu = 0 vanish (Lemma 1).
3. For b_nu >= 1, put a = b - e_nu. Let beta_a be the exponent vector (a_0+1, a_0+1, a_1+1, ..) on g = (phi_0, psi_0, ..). By Lemma 1,
   Res[A_i d_i phi_nu psi_nu / S_b] = Res[A_i d_i phi_nu / g^(beta_a + e_(phi_nu))],
   and the psi-term gives the same with e_(psi_nu).
4. Reindex. The map (b, nu) with b_nu >= 1  ->  (a = b - e_nu, nu) is a bijection onto {|a| = m} x {nu}. Also b! = a! (a_nu + 1), and a_nu + 1 = beta_(a,j) for both slots j of pair nu.
5. Therefore
   R_(m+1)(sum_i A_i d_i F) = sum_(|a|=m) a! sum_i sum_(j=1..n) beta_(a,j) Res[A_i d_i g_j / g^(beta_a + e_j)]
                            = sum_(|a|=m) a! sum_i Res[d_i A_i / g^(beta_a)]   (Lemma 2)
                            = R_m(div A).   QED.

**Scope.**
- m = 0 is Lemma 2.1(3) of note 3.
- The proof does not use homogeneity, linearity of phi, or deg psi = d-1.
- It is a proof over C. That the MOD p statement follows for these primes is ARG: after clearing universal denominators, the identity is a polynomial identity in the input coefficients. This is standard, but I did not check it. The MOD p computations confirm it directly at the tested instances.

### Assessment of the offered ARG
The ARG says: "R_m is the residue form of the Gaussian pairing P -> integral of P e^(-F/s); integration by parts gives the identity." It is sound as a heuristic but is not a proof as stated.

**What is right.**
- In coordinates (u, v) with F = uv, the integral of u^alpha v^beta e^(-uv/s) over the real form is pi delta_(alpha beta) alpha! s^(alpha+1). Also Res[u^alpha v^beta / (u^(a+1), v^(a+1))] = delta_(alpha a) delta_(beta a).
- So the Gaussian pairing has the form sum_a a! s^(a+1) Res[P/(u^(a+1), v^(a+1))]. This correctly explains the weights a!.
- Integration by parts, integral of d_i(A_i e^(-F/s)) = 0, gives integral of (div A) e^(-F/s) = s^(-1) times integral of (A . grad F) e^(-F/s). Its graded pieces in s are B1.

**What is missing.**
- (phi, psi) are not global coordinates: psi is nonlinear, and there are Jacobian factors.
- No contour is given for the Gaussian integral, and its convergence is not addressed.
- "Residue form of the pairing" is defined only by analogy.

The proof above is the exact residue-calculus version of the same integration by parts (Stokes on the residue cycle), and it needs none of these.

## 2. Claim B2: Taylor coefficients of r(e) = Res[P/(phi_nu + e a_nu, psi_nu + e b_nu)]

### Computation: CONFIRMED (MOD p) at every tested instance, including (k,d) = (3,4)
I computed the Taylor coefficients directly, in three ways (b2_core.sing, run_b2.sh, logs/b2_*.log).

**M1 (all cases).**
- Compute a reduced Groebner basis of (g + e h, e^3) in ZZ/p[x, e], with the global order (dp(x), dp(e)).
- Checked per instance: vdim = 3 prod deg; there are exactly 3 standard monomials in x-degree t, always m0, e m0, e^2 m0; and NF(Jac_e), e NF(Jac_e), e^2 NF(Jac_e) are independent.
- Then solve NF(P) = c(e) NF(Jac_e) in the free rank-1 ZZ/p[e]/(e^3)-module, and set r = prod deg * c(e).
- Its e^0 term must equal R_0(P); it did in every instance.

**M2 (cases (1,3), (1,4), (2,3); seed 1; both primes).** The residue over the fraction field ZZ/p(e), with num/den expanded as a Taylor series.

**M3 (all cases).** The sum over c in N^n with |c| <= 2 of (-e)^|c| Res[P h^c / g^(c+1)] (Lemma E below).

**Inputs.**
- Per instance: 4 dense random P of degree t and 4 sparse P (1 to 4 random monomials).
- Per case: 2 seeds x 2 primes, giving 16 dense P and 16 sparse P.
- I had planned extra (3,4) seeds; they never ran because of the stop.

**Controls on the e^2 coefficient:** drop the 1/2; flip the sign of R_1(P G2); set the weights in R_2 to 1.

| (k,d) | P type | e^0, e^1, e^2 agree | e^1 nonzero | e^2 nonzero | controls equal (no-1/2 / flip / w1) | M1=M3 | M1=M2 |
|---|---|---|---|---|---|---|---|
| (1,3) | dense | 16/16 each | 16/16 | 16/16 | 0 / 0 / 0 | 16/16 | 8/8 |
| (1,3) | sparse | 16/16 each | 10/16 | 16/16 | 0 / 6 / 4 | 16/16 | 8/8 |
| (1,4) | dense | 16/16 each | 16/16 | 16/16 | 0 / 0 / 0 | 16/16 | 8/8 |
| (1,4) | sparse | 16/16 each | 12/16 | 16/16 | 0 / 4 / 0 | 16/16 | 8/8 |
| (2,3) | dense | 16/16 each | 16/16 | 16/16 | 0 / 0 / 0 | 16/16 | 8/8 |
| (2,3) | sparse | 16/16 each | 14/16 | 16/16 | 0 / 2 / 0 | 16/16 | 8/8 |
| (2,4) | dense | 16/16 each | 16/16 | 16/16 | 0 / 0 / 0 | 16/16 | not run |
| (2,4) | sparse | 16/16 each | 8/16 | 8/16 | 8 / 8 / 8 | 16/16 | not run |
| (3,3) | dense | 16/16 each | 16/16 | 16/16 | 0 / 0 / 0 | 16/16 | not run |
| (3,3) | sparse | 16/16 each | 10/16 | 14/16 | 2 / 6 / 4 | 16/16 | not run |
| (3,4) | dense | 16/16 each | 16/16 | 16/16 | 0 / 0 / 0 | 16/16 | not run |
| (3,4) | sparse | 16/16 each | 4/16 | 8/16 | 8 / 12 / 10 | 16/16 | not run |

**Results.**
- Totals: 192 P. All e^0, e^1 and e^2 coefficients agree with R_0(P), -R_1(P G1) and (1/2) R_2(P G1^2) - R_1(P G2).
- M1 = M3 in all 192 cases, and M1 = M2 in all 48 cases where M2 ran.
- With dense P, all 96 e^2 predictions are nonzero and no control ever matches.
- Controls match only for sparse P where the piece the control changes vanishes. Every sparse case where a control matched has e^2 prediction 0 or a zero R_1(P G2) / R_2 part.

**The decisive case (3,4).** Here the e^2 prediction uses R_2 in degree 16, which equals the socle degree (2k+2)(d-2). Each (3,4) instance took about 25 s with M1, so the fraction-field timeout at t4 is avoided.

### Proof: PROVED (AI, unreviewed), over C, for all k and d (including the e^0 and e^1 parts)

**Lemma E (expansion).** For small |e|:
r(e) = sum over c in N^n of (-e)^|c| Res[P h^c / g^(c+1)],
where g = (phi_0, psi_0, ..) and h = (a_0, b_0, ..).

*Proof.* Fix Gamma = {|g_j| = eps}. For |e| < eps / max over Gamma of |h_j|, the sequence f = g + e h has f_j != 0 on Gamma.
1. Let I(Q) = (2 pi i)^(-n) times the integral over Gamma of Q dx / prod f_j. Then I kills (f)_sigma. For Q = Q' f_j the integrand no longer involves f_j. Gamma is the boundary of {|g_j| <= eps, |g_i| = eps for i != j}, and on that chain f_i != 0 for i != j, so Stokes gives 0. Since S_sigma/(f)_sigma is 1-dimensional (f is regular for small e), I = mu(e) Res_f on S_sigma.
2. I(Jac f) = (2 pi i)^(-n) times the integral of dw/w over f(Gamma). The cycles f_s(Gamma), with f_s = g + s e h and s in [0,1], form a homotopy inside (C*)^n. So I(Jac f) = Res_g[Jac g] = prod deg (LIT at s = 0), which equals Res_f[Jac f]. Hence mu = 1.
3. On Gamma, 1/prod(g_j + e h_j) = prod_j sum_(c_j) (-e h_j)^(c_j) / g_j^(c_j+1), and this converges uniformly. Integrate term by term; each term is the residue for the sequence g^(c+1) over the same cycle.

**Algebra for e^1 and e^2.** Write pair nu as the slots (phi_nu, psi_nu), with h = (a_nu, b_nu). Lemma 1 gives two rules: a factor phi_mu or psi_mu over a simple pole kills the term, and phi psi / (phi^2 psi^2) = 1/(phi psi).

*e^1.*
-R_1(P G1) = -sum_nu Res[P (phi_nu b_nu + a_nu psi_nu) / (pair nu squared)]
           = -sum_nu ( Res[P b_nu / (phi_nu, psi_nu^2)] + Res[P a_nu / (phi_nu^2, psi_nu)] ),
which is the |c| = 1 part of Lemma E.

*e^2.* Write
(1/2) R_2(P G1^2) = sum_nu Res[P G1^2 / (pair nu cubed)] + (1/2) sum_(nu != mu) Res[P G1^2 / (pairs nu and mu squared)].
- The cubed term gives, for pair nu: a_nu^2/(phi^3 psi) + 2 a_nu b_nu/(phi^2 psi^2) + b_nu^2/(phi psi^3).
- The (nu, mu) term gives the four products of (a_nu/(phi_nu^2 psi_nu) or b_nu/(phi_nu psi_nu^2)) with the same expression for mu. It also gives a_nu b_nu/(pair nu ^1, pair mu ^2) + a_mu b_mu/(pair mu ^1, pair nu ^2), coming from the squares of the nu-part and mu-part of G1.
- The term -R_1(P G2) = -sum_nu sum_mu Res[P a_mu b_mu / (pair nu squared)] removes one of the two copies of a_nu b_nu/(phi^2 psi^2) (the mu = nu terms) and exactly the extra a_mu b_mu terms (mu != nu).
- What remains is sum over |c| = 2 of Res[P h^c / g^(c+1)], the e^2 part of Lemma E. QED.

The same MOD p caveat applies as for B1: the transfer from C to ZZ/p is ARG, and the computations confirm it directly.

### Caution on how B2 is interpreted (ARG)
B2 is an unconditional residue identity. So agreement in t4/t5-style tests is not empirical evidence about periods: it would hold for any (k,d), whatever the period formula is.

Its value for the programme is as a derivation. Assume:
- (a) the period of P Omega/F_e^(k+1) over the transported class [Y] equals kappa r(e), with kappa independent of e (D-POINTWISE applied to (F_e, Y_e));
- (b) I_1 = kappa/(k+1) R_1 in degree t + d (Lemma 2.1).

Comparing e^2 coefficients gives
(k+1)(k+2)/2 I_2(P G1^2) - (k+1) I_1(P G2) = kappa ((1/2) R_2(P G1^2) - R_1(P G2)),
and therefore
I_2(P G1^2) = kappa k!/(k+2)! R_2(P G1^2) for all P, a, b.
For (3,4) this lands in the socle degree.

I did not check (a) or (b). Whether the classes P G1^2 reach the socle of the Jacobian ring of F is OPEN here; it is plausible for generic data.

## 3. Verdicts
- **Claim B1:** CONFIRMED (MOD p) at every tested instance (269/269 nonzero equalities; the controls discriminate). PROVED (AI, unreviewed) over C for all m, by the short residue-calculus proof above. Coverage was PARTLY limited by time: (3,4) only for m <= 2 at one prime; (2,4) m = 4 has 1 test; (3,3) m = 4 has 3 tests.
- **Claim B2:** CONFIRMED (MOD p) at every tested instance, including (3,4): 192/192 P, and 96/96 dense P with nonzero e^2 prediction. PROVED (AI, unreviewed) over C as a residue identity. Using it as a test of the socle-degree period formula is ARG-level and depends on ingredients I did not check.
- **The ARG for B1:** a heuristic that is correct in spirit; the proof above supersedes it.
- **Corrections:** none to the claimed formulas.

## Files
- PREREG.md
- res28.lib (residue code)
- n0_sanity.sing / n0_sanity.log
- b1_core.sing, run_b1.sh
- b2_core.sing, run_b2.sh
- batch_*.sh (the sequence of runs)
- summarize.py, which writes summary.txt
- logs/ (all runs; logs/prelim holds the discarded early variants)
