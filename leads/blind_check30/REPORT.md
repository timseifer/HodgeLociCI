# Blind check 30: report

Claude (AI) for Timothy Seifert, 13 Dec 2026. Not reviewed by a person. Nothing here is a proof or disproof of the
Hodge conjecture.

**Independence.** Read: leads/third_order/t7/PREREG.md, blind_check28/REPORT.md, blind_check29/REPORT.md, the registry
entries D-RESIDUE-IBP-AND-TRANSPORT-IDENTITIES, D-THIRD-ORDER-FORMULA-QUARTIC-SIXFOLD, O-THIRD-ORDER-PERIOD-FORMULA,
and M2/HodgeLociCI/FermatDoc.m2. Not opened or run: t7/*.m2, t7/*.log, t8_*, t8out/. All residue code is new
(res30.m2, Macaulay2 1.22); the package was used only for fermatRing, fermatRoot, fermatPeriodPolynomial and
fermatPeriodGD. PREREG.md was written before computing.

Labels: EXACT / MOD p / NUMERICAL / PROVED (AI, unreviewed) / ARG / LIT / OPEN.

## 0. Residue code (res30.m2) and sanity checks (MOD p; logs/n0_sanity.log)
Res[Q/g] = prod(deg g_i) * c(Q)/c(det Jac g), with c the coefficient of the unique standard monomial in socle degree
(GRevLex Groebner basis), and Res = 0 off the socle degree. Built-in asserts: dim 0, vdim = prod deg, a 1-dimensional
socle, c(Jac) != 0. Sequence order (phi_0, psi_0, phi_1, ...), the same on both sides of every identity.
Sanity checks, all 16 pass: one variable, Res[x^(a-1)/(c x^a)] = 1/c (5 cases); monomial complete intersection;
Res[Jac/g] = prod deg (3 cases); transformation law for random C (3 cases, values nonzero); check 28's
integration-by-parts lemma (3 cases, values nonzero).

## 1. Claim 1 (Fermat point): CONFIRMED (MOD p), and PROVED (AI, unreviewed) for all k, d, m

### Computation (c1_fermat.m2, run_c1.sh, logs/c1_*.log)
- **Setting.** Primes 31081 and 31121 (both = 1 mod 8 and 1 mod 10; not the primes used in t7).
  - phi_nu = x_2nu - z x_2nu+1, psi_nu = (x_2nu^d + x_2nu+1^d)/phi_nu (exact division asserted).
  - P = fermatPeriodPolynomial; the script asserts P = det Jac(phi_0, psi_0, ...).
  - I_m = fermatPeriodGD(P, f, k+1+m). kappa is fitted once, at m = 0.
- **Two residue paths.** R_m is computed with (a) the full n-variable code and (b) a factorised path (products of
  binary residues, possible because the Fermat sequences are block-diagonal in the variable pairs). The two paths
  agreed in every test.
- **Forms tested at each order:**
  - "I": x^r prod x_j^d, where x^r is complementary to a monomial of P (nonzero periods);
  - "mix": a random combination of three type-I forms and one random monomial;
  - "rand": random monomials, mostly with period 0;
  - "low": monomials with all exponents <= d-2. These are the Fermat Jacobian-ring basis; they exist only up to
    the socle degree, and there I_m = 0 for m >= 1, so R_m must also vanish.

Results. Each row is one prime; there were 3 or 4 forms per type and order.

| (k,d) | p | m | below the socle at | I = kappa k!/(k+m)! R_m | type I/mix nonzero |
|---|---|---|---|---|---|
| (1,5) | 31081 | 0..4 | m = 0, 1 | all 68/68 | all |
| (2,4) | 31081 | 0..4 | m = 0, 1 | all 68/68 | all |
| (2,4) | 31121 | 0..3 | m = 0, 1 | all 56/56 | all |
| (3,5) | 31081 | 0..3 | m = 0, 1, 2 (deg 22 < 24) | all 60/60 | all |
| (3,5) | 31121 | 0..3 | m = 0, 1, 2 | all 45/45 | all |
| (4,4) | 31081 | 0..2 | m = 0, 1, 2 (deg 18 < 20) | all 36/36 | all |
| (4,4) | 31121 | 0..2 | m = 0, 1, 2 | all 36/36 | all |

- **Totals.** 369/369 equal, with full = factorised in all of them. Every type-I and mix form had a nonzero period.
  On the "low" forms (I = 0 for m >= 1), R_m was 0 as well.
- **Negative controls.**
  - Weights prod a! replaced by 1: this changes nothing at m <= 1, where every weight is 1. At m >= 2 it fails on
    most type-I and mix forms. For example, at p = 31081 it matched 0 of 8 nonzero forms at each of (2,4) m = 3, (2,4) m = 4 and (3,5) m = 3.
  - Constant k!/(k+m)! replaced by 1/m!: this fails on every nonzero form with m >= 1.
  - So the test discriminates.
- **kappa (MOD p).** In all 8 runs, kappa = (-1)^(k+1) d^(2k+2). The proof below explains this value.

### Proof at the Fermat point: PROVED (AI, unreviewed), for all k, d, m
The Fermat case follows from B1 plus two elementary facts, so it is not independent evidence for the below-socle
content at a general F.

1. **Factorisation (elementary).** The sequence (phi_nu^(a_nu+1), psi_nu^(a_nu+1))_nu is block-diagonal in the
   variable pairs. So S/(g) is the tensor product of the binary quotients, its socle is the product of the binary
   socles, and det Jac and prod deg are products.
   - Hence Res[prod_nu q_nu / g] = prod_nu Res_nu[q_nu / g_nu], and the residue is 0 unless every block degree equals
     its socle degree (a block-multigrading argument).
   - Consequently, for a monomial x^b of degree t + md, R_m(x^b) = 0 unless b_2nu + b_2nu+1 = (a_nu+1)d - 2 for some
     a with |a| = m.
   - If all b_j <= d-2, then every pair sum is <= 2d-4. That forces a = 0, so R_m(x^b) = 0 for m >= 1. This matches
     the Griffiths-Dwork rule (I_m = 0 on these monomials for m >= 1).
2. **Recursion.** If b_j >= d-1, then x^b = (1/d) x^(b-(d-1)e_j) dF/dx_j. B1 (check 28, PROVED (AI, unreviewed)) then
   gives
   R_m(x^b) = ((b_j - d + 1)/d) R_(m-1)(x^(b - d e_j)).
   fermatPeriodGD uses the same rule with the extra factor 1/(k+m). So I_(m-1) = c_(m-1) R_(m-1) implies
   I_m = (c_(m-1)/(k+m)) R_m on monomials, which gives c_m = kappa k!/(k+m)!.
3. **Base case m = 0 (transformation law).** Write dF/dx_i = sum_j C_ij g_j, where the columns of C are the Jacobian
   rows of (phi, psi) with each pair swapped. Then det C = (-1)^(k+1) det Jac = (-1)^(k+1) P.
   - The transformation law gives Res[x^b/(phi, psi)] = (-1)^(k+1) Res[x^b P / (d x_i^(d-1))_i].
   - Res[prod x_i^(d-2) / (d x_i^(d-1))] = d^(-n).
   - Hence Res[x^b/(phi,psi)] = (-1)^(k+1) d^(-n) [coefficient of x^((d-2) - b) in P] = (-1)^(k+1) d^(-n) I_0(x^b).
   - So kappa = (-1)^(k+1) d^(2k+2), matching all 8 fitted values.

**What this proof assumes.** It takes as given that fermatPeriodGD computes the true periods. That rests on the
Griffiths-Dwork reduction and the Movasati-Villaflor Loyola linear-cycle formula (LIT, as the package itself labels
it). It also uses B1 (AI, unreviewed). The C -> ZZ/p transfer is ARG; the MOD p runs confirm it directly.

## 2. Claim 2 (residue expansion at random F): CONFIRMED (MOD p), and PROVED (AI, unreviewed) at all orders

### Computation (c2_transport.m2, run_c2.sh, logs/c2_*.log)
- **LHS** (does not use Lemma E). The Taylor coefficients of r(e) are computed by linear algebra in degree t over
  A = ZZ/p[e]/(e^(M+1)):
  - V = S_t (x) A, and W = the span of e^s x^mu (g_i + e h_i).
  - Asserted: rank W = (M+1)(dim S_t - 1) and V = W + A Jac_e, so V/W is free of rank 1.
  - Solve [P] = alpha(e)[Jac_e]; then r = prod deg * alpha.
- **RHS.** sum_j (-1)^j/j! R_j(P D^j) with D = e G1 + e^2 G2, using the own residue code. Products are reduced
  factor by factor.
- **Data.**
  - Linear Y: phi_nu = x_nu, with psi_nu, a_nu, b_nu dense random.
  - Complete intersection (CI) Y: phi_nu, psi_nu, a_nu, b_nu dense random of degrees (dphi, d - dphi).
  - P dense random of degree t, 3 per run.

| case | order | p | LHS = RHS | LHS != 0 | control "no 1/j!" equal | control "weights 1" equal |
|---|---|---|---|---|---|---|
| (1,3) linear | e^0..e^4 | 32003, 31991 | 30/30 | 30/30 | only at e^0, e^1 (forced); 0/18 at e^2..e^4 | same |
| (1,4) linear | e^0..e^4 | 32003, 31991 | 30/30 | 30/30 | 0/18 at e^>=2 | 0/18 |
| (2,3) linear | e^0..e^4 | 32003, 31991 | 30/30 | 30/30 | 0/18 at e^>=2 | 0/18 |
| (2,4) linear | e^0..e^3 | 32003 | 12/12 | 12/12 | 0/6 at e^>=2 | 0/6 |
| (3,3) linear | e^0..e^3 | 32003 | 12/12 | 12/12 | 0/6 at e^>=2 | 0/6 |
| CI k=1, d=4, deg phi=2 | e^0..e^4 | 32003, 31991 | 30/30 | 30/30 | 0/18 at e^>=2 | 0/18 |
| CI k=1, d=5, deg phi=2 | e^0..e^3 | 32003 | 12/12 | 12/12 | 0/6 at e^>=2 | 0/6 |
| CI k=2, d=4, deg phi=2 | e^0..e^3 | 32003 | 8/8 (2 P; about 35 min) | 8/8 | 0/4 at e^>=2 | 0/4 |

The controls necessarily agree at e^0 and e^1, because 1/j! = 1 and every weight is 1 there. From e^2 on, they never
agree.

### Proof: PROVED (AI, unreviewed), over C, all orders, all k
This holds for any homogeneous regular sequence (phi, psi) with deg phi_nu + deg psi_nu = d, deg a_nu = deg phi_nu
and deg b_nu = deg psi_nu. It generalises check 28's B2.

**Ingredients** (check 28, AI, unreviewed):
- Lemma E: r(e) = sum_(gamma,delta) Res[P (-e a)^gamma (-e b)^delta / (phi^(gamma+1), psi^(delta+1))], with
  multi-indices over the pairs.
- Lemma 1: Res[h phi_nu / (.., phi_nu^(c+1), ..)] = Res[h / (.., phi_nu^c, ..)], and 0 at c = 0; the same for psi.

**Steps:**
1. **Removing the |alpha| = j constraint.** P D^j is homogeneous of degree t + jd. The residue over
   sym(alpha, alpha) := (phi^(alpha+1), psi^(alpha+1)) vanishes off its socle degree t + |alpha| d. Hence
   R_j(P D^j) = sum over ALL alpha of alpha! Res[P D^j / sym(alpha, alpha)], and
   RHS = sum_alpha alpha! Res[P exp(-D) / sym(alpha, alpha)], as a formal power series in e.
2. **Expanding.** Write D = sum_nu (e A_nu Psi_nu + e B_nu Phi_nu + e^2 A_nu B_nu), where Phi = phi, Psi = psi,
   A = a, B = b. Expand exp(-D) = prod_nu exp(-D_nu) as a polynomial in (Phi, Psi) with coefficients in C[A, B, e].
   Lemma 1 turns a factor Phi^i Psi^j over sym(alpha, alpha) into the symbol sym(alpha - i, alpha - j), or 0.
   So the RHS is a sum of Res[P A^mu B^nu / sym(gamma, delta)], and the coefficient of sym(gamma, delta) is a
   product over pairs of
   K(gamma, delta) = sum_alpha alpha! [Phi^(alpha-gamma) Psi^(alpha-delta)] exp(-D_nu).
3. **Evaluating K.** Put x = -eB and y = -eA. The coefficient extraction gives
   K = e^(-xy) sum_alpha alpha!/((alpha-gamma)!(alpha-delta)!) x^(alpha-gamma) y^(alpha-delta)
     = e^(-xy) d_x^gamma d_y^delta e^(xy)
     = sum_i binom(gamma,i) delta!/(delta-i)! x^(delta-i) y^(gamma-i)   (Leibniz rule).
   This identity was checked EXACTLY over QQ for gamma, delta <= 5, through total degree 14 (c2_leibniz.m2,
   logs/c2_leibniz.log).
4. **Degree count.** The term with i > 0 has a numerator whose degree is short by i d. Its residue therefore
   vanishes. Only i = 0 survives: (-e a)^gamma (-e b)^delta over sym(gamma, delta). This is exactly Lemma E. QED.

**Remarks on the proof.**
- This is the residue form of the Gaussian shift w -> w - eA. Check 28's e^1 and e^2 bookkeeping are the first two
  cases of it.
- The proof does not use linearity of phi; that is why the complete-intersection case is covered.
- Over ZZ/p, the statement needs p > M (for the 1/j!) and the usual C -> ZZ/p transfer (ARG). The MOD p runs confirm
  it directly at the instances.

## 3. Claim 3 (all-order formula in every degree): the algebra is CORRECT; the derivation is ARG with LIT inputs

### Commutative algebra
- **S/K is an Artinian complete intersection with socle degree t** (PROVED, standard).
  - If F = sum phi psi is smooth, then {phi = psi = 0} lies in Sing(X), so it is empty. Hence (phi, psi) is a regular
    sequence.
  - The socle degree is sum deg - n = (k+1)d - (2k+2) = t.
- **Generator degrees (PROVED).** K^j/K^(j+1) is generated over S/K by products of j generators. These have degree
  <= j * max(deg phi, deg psi) <= j(d-1), since deg phi >= 1.
  - So (K^j/K^(j+1)) vanishes above t + j(d-1), and S/K^m vanishes above t + (m-1)(d-1).
  - This is sharper than t7's "t + m(d-1) + 1"; t7's statement is correct but not tight.
  - Computed top degrees (MOD p, logs/c3_algebra.log) equal t + (m-1) * maxgendeg exactly for (1,4), (1,3) and the CI
    case (1,4, deg phi 2), m <= 3.
- **(K^m)_(t+md) = S_t (K_d)^m (PROVED).**
  - Each generator g of degree delta <= d-1 times a form of degree d - delta is an element of K_d.
  - A cofactor of degree t + sum(d - delta_i) is a sum of products of forms of degrees t, d - delta_1, ...,
    d - delta_m.
- **Polarisation.** Products of m elements of K_d lie in the span of m-th powers when m! is invertible (char 0 or
  p > m). This is needed only for a char-p version of the argument; over C it holds.
  - MOD p check, rank of span{P G1^m} versus dim S_(t+md):
    - full at p = 32003 for (1,4), (1,3) and CI (1,4), m <= 3;
    - full at p = 5, m = 3 (969/969);
    - deficient at p = 3, m = 3 (870/969), the expected failure when p <= m;
    - 454/455 at p = 2, m = 2 (inconclusive, since sampling over F_2 is weak).
  - The (2,3) m = 2 rank run timed out (900 s).
- **Expansion coefficient (EXACT).** binom(-(k+1), j) = (-1)^j (k+j)!/(k! j!). So binom(-(k+1), j) k!/(k+j)! =
  (-1)^j/j!. Correct.

### The induction (ARG)
At F_e = F + D:
1. The period of P Omega/F_e^(k+1) over [Y_e] equals sum_j binom(-(k+1), j) I_j(P D^j). This is the expansion of
   1/(F + D)^(k+1) on a fixed tube, for small e.
2. It also equals kappa r(e) (the zeroth-order formula at F_e), and r(e) = sum_j (-1)^j/j! R_j(P D^j) (Claim 2).
3. Compare e^m coefficients. By induction, every j < m term cancels, because binom(-(k+1), j) c_j = kappa (-1)^j/j!.
   What remains is binom(-(k+1), m) I_m(P G1^m) = kappa (-1)^m/m! R_m(P G1^m).
4. Polarisation and the algebra above then give I_m = kappa k!/(k+m)! R_m on all of S_(t+md).

Notes:
- **Griffiths-Dwork and B1 are not needed.** The induction alone fixes I_m. That GD and B1 hold for both sides is
  then a consistency check.
- **Scope.** The argument is pointwise, at every smooth F containing Y (Fermat included).

### Gaps (every one I see)
1. **(LIT) The zeroth-order formula at every F_e near F, with a kappa independent of F.**
   - Villaflor Loyola, Thm 1.1/1.2 (arXiv 1812.03964, Manuscripta Math. 2021, DOI 10.1007/s00229-021-01290-x) covers
     only pole order n/2 + 1. It says that the integral of res(P Omega/F^(n/2+1)) over Z is a universal constant times
     c, where P det Jac(H) = c det Hess(F) mod J.
   - Translation to residues: the transformation law gives Res[P/H] = +-Res[P det Jac H / dF]. Also
     Res[Hess/dF] = (d-1)^n * (prod deg normalisation). So the formula is equivalent to I_0 = kappa Res[P/H].
   - I did not check this translation against the paper's own normalisation. I read the theorem only through a
     summary of ar5iv; the constant and its sign are unverified.
2. **(ARG, standard) Transport.** [Y_e] is the parallel transport of [Y] (a flat family of cycles). Periods are
   differentiated under the integral on a fixed tube in P^(2k+1) minus X_e. Orientations and the sign of [Y_e] are
   constant in e. The same Omega and residue conventions must be used at all pole orders.
3. **(AI, unreviewed) Lemma E and Lemma 1** (check 28), which my proof of Claim 2 uses.
4. **Openness.** F_e is smooth for small e, and (phi + e a, psi + e b) stays regular. Both are open conditions (fine).
5. **(ARG) The C -> ZZ/p transfer** for every MOD p statement; polarisation needs p > m only in char p.
6. **Definition of I_m.** I_m is defined via fermatPeriodGD at Fermat and via the tube integral in general. The two
   agree by Griffiths-Dwork (LIT). That is used only in Claim 1, not in the induction.
7. **Not addressed.** Cycles other than complete intersections (for example combinations of classes) are covered only
   by linearity in [Y]. kappa depends on the class, so a sum of cycles gives sums of residue functionals; that is
   fine but untested here.

### Literature (web search, 13 Dec 2026; LIT, summaries only, not full readings)
- **Villaflor Loyola, Periods of complete intersection algebraic cycles** (https://arxiv.org/abs/1812.03964;
  https://ar5iv.labs.arxiv.org/html/1812.03964). Pole order n/2 + 1 only: the integral of
  res(det Jac(H) Omega/F^(n/2+1)) and Thm 1.2 for P in degree (d-2)(n/2+1). In the parts I read, nothing is said
  about higher pole orders.
- **Villaflor Loyola, PhD thesis "Periods of algebraic cycles"** (IMPA;
  https://w3.impa.br/~hossein/myarticles/Roberto_Villaflor_Thesis.pdf).
  - Thm 2.6.1 (general smooth hypersurfaces, CI cycles) and Thm 2.4.1 (Fermat, linear cycles) fix q = n/2: middle
    piece only.
  - Thm 1.6.1 is a Carlson-Griffiths residue formula for all q, but it is not used to integrate over cycles.
- **Movasati, Villaflor Loyola, Periods of linear algebraic cycles** (https://arxiv.org/abs/1705.00084). Fermat only,
  via Carlson-Griffiths. Higher pole orders at Fermat then follow from Griffiths-Dwork, which is what fermatPeriodGD
  does.
- **Villaflor Loyola, Toric differential forms and periods of complete intersections**
  (https://arxiv.org/abs/2306.12931). Middle piece only.
- **Movasati, On a Hodge locus** (https://arxiv.org/pdf/2211.11405) and **Leaf schemes and Hodge loci**
  (https://arxiv.org/abs/2502.19988). Taylor series of periods around Fermat-type points, computed by machine. I did
  not read Section 3.10 / Thm 3.6 of the latter.
- **Kloosterman, Hodge loci associated with linear subspaces intersecting in codimension one**
  (https://ar5iv.labs.arxiv.org/html/2401.10775). First-order (tangent space) methods only.
- **Carlson-Griffiths 1980** (Infinitesimal variations of Hodge structure and the global Torelli problem). This is the
  residue / Jacobian-ring description of cup products. It is cited by the above, but I did not read it.
- **Dan.** I found nothing by Dan giving higher pole-order periods of CI cycles; his work cited in the search is on
  Hodge / Noether-Lefschetz loci at first order.
- **Verdict.** I found no published formula for periods of P Omega/F^(n/2+1+m), m >= 1, over complete-intersection
  cycles at a general (non-Fermat) hypersurface. The search was not exhaustive: OPEN as far as I can tell.

## Verdicts
- **Claim 1:** CONFIRMED (MOD p). 369/369 tests, two primes, (1,5), (2,4), (3,5), (4,4), including degrees below the
  socle; the controls discriminate; two independent residue paths agree. It is also PROVED (AI, unreviewed) at the
  Fermat point for all k, d, m, from B1 plus factorisation plus the transformation law, with kappa =
  (-1)^(k+1) d^(2k+2) in the package normalisation.
  - Caveat: because of this proof, the Fermat test cannot distinguish the formula from B1. It is not independent
    evidence for the general-F, below-socle statement.
- **Claim 2:** CONFIRMED (MOD p). 164/164 coefficients, all nonzero, for linear (1,3), (1,4), (2,3) through e^4,
  (2,4) and (3,3) through e^3, CI (1,4) through e^4, and CI (1,5) and CI (2,4) through e^3. The "no 1/j!" and "weights 1" controls
  never matched at e^2 or above. It is also PROVED (AI, unreviewed) over C at all orders (Gaussian-shift / Leibniz
  identity plus degree count), given check 28's Lemma E and Lemma 1.
- **Claim 3:** the commutative algebra is correct; the vanishing bound is sharper than stated, and generator degrees
  hold for CI as well. Polarisation is fine over C, and needs p > m in char p (confirmed by a p = 3, m = 3 failure).
  The coefficient identity is exact. The derivation I_m = kappa k!/(k+m)! R_m in every degree and every m is a valid
  ARG, conditional on the LIT zeroth-order formula at all nearby F_e with fixed kappa (normalisation not re-checked),
  standard transport, and check 28's Lemma E (AI, unreviewed). It does not need GD or B1.
- **Corrections:** none to the claimed formulas. One minor point: t7's vanishing bound is correct but not sharp.

## Files (leads/blind_check30/)
PREREG.md, REPORT.md, res30.m2 (residue code), n0_sanity.m2, c1_fermat.m2 with run_c1.sh, c2_transport.m2 with
run_c2.sh, c3_algebra.m2, c2_leibniz.m2, logs/.
