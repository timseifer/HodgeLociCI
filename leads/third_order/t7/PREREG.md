# t7: the third-order period formula BELOW the socle degree (13 Dec 2026, written before any t7 run)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Registry: O-THIRD-ORDER-PERIOD-FORMULA (open below the
socle), D-THIRD-ORDER-FORMULA-QUARTIC-SIXFOLD (the socle case), D-RESIDUE-IBP-AND-TRANSPORT-IDENTITIES (B1, B2).
Notation: Y = {phi = 0} a linear k-plane on X = {F = 0} of degree d in P^(2k+1), K = (phi_0..phi_k, psi_0..psi_k),
t = (k+1)(d-2), sigma = (2k+2)(d-2), I_m(f) = period of f Omega / F^(k+1+m) over [Y] (f of degree t + m d).
Claim to test: I_2 = kappa k!/(k+2)! R_2 in degree t + 2d also when t + 2d < sigma. Smallest cases: (k, d) = (3, 5)
(t + 2d = 22 < 24) and (4, 4) (18 < 20).

(A) Algebra. The transport argument (B2 + Lemma 2.1 + Griffiths-Dwork/B1) gives I_2 = c R_2 on (K^2 + J) in degree
t + 2d (S_t K_d^2 = (K^2)_(t+2d) since K^2 is generated in degrees <= 2d). Compute h = dim (S / (J + K^2))_(t+2d), at
Fermat (EXACT: J monomial) and at a random F containing Y (MOD p).
- h = 0 at random F -> the formula holds in degree t + 2d at general F (PROVED (AI, unreviewed), same conditions as the
  socle case). h = 0 at Fermat -> also at Fermat.
- h > 0 -> transport leaves an h-dimensional part of I_2 undetermined; go to (B).
(B) Direct test at the Fermat point (fermatPeriodGD: Griffiths-Dwork reduction plus the period formula for linear
spaces; the package labels it COMPUTED ONLY). Fit kappa from m = 0 (I_0 = kappa R_0 on random forms of degree t);
check m = 1 (Lemma 2.1(3): I_1 = kappa/(k+1) R_1) as a control; then compare I_2 with kappa/((k+1)(k+2)) R_2 on random
sparse forms of degree t + 2d, including forms NOT in K^2 + J.
- All agree -> the formula holds at Fermat in that degree (MOD p), including on the part transport leaves free.
- Disagreement only on forms outside K^2 + J -> the formula fails below the socle; record the defect functional
  (I_2 - c R_2 is then a functional on (S/(J + K^2))_(t+2d)).
- Disagreement on forms inside K^2 + J -> a bug or a failure of Lemma 2.1 / of the transport argument; stop and check.
Controls: m = 1 agreement; an above-socle case (k, d) = (1, 5) or (2, 4) must agree at m = 2.

## Addendum (13 Dec 2026, after the (A) results, before the m >= 3 runs)
(A) gave h = 0 at (1,5), (2,4), (3,5). This is general (ARG): S/K is Artinian with socle degree t and K^(j)/K^(j+1) is
generated in degrees <= j(d-1), so S/K^m = 0 in degree t + m(d-1) + 1 <= t + md. Hence (K^m)_(t+md) = S_(t+md) =
S_t (K_d)^m, and the transport argument at order m fixes I_m on ALL of degree t + md, given (i) the zeroth-order formula
I_0 = kappa Res[P/(phi, psi)] at every smooth F containing a linear k-plane (Lemma 2.1(1); for complete intersections
Villaflor Loyola, "Periods of complete intersection algebraic cycles" -- LIT, to be re-read) and (ii) the residue
expansion  Res[P/(phi + e a, psi + e b)] = sum_j (-1)^j/j! R_j(P (F_e - F)^j)  (its e^1, e^2 parts are B2).
Conjecture to test: I_m = kappa k!/(k+m)! R_m in every degree, every m.
Runs: t7 with m up to 3 (and 4 where cheap) at the Fermat point (direct periods), and t8: identity (ii) at orders 3, 4
for random F, MOD p (residues only). Outcomes: agreement -> the all-order formula (MOD p evidence + ARG);
disagreement of (ii) at order m -> the formula fails at order m at a general point (or the identity has another form);
disagreement in t7 at m = 3 with (ii) holding -> a bug in one of the two engines.

## Outcome (13 Dec 2026)
(A) h = 0 at (1,5), (2,4), (3,5), (4,4), at Fermat and at a random F (as the general ARG predicts).
t7, Fermat point, I_m (fermatPeriodGD) vs kappa k!/(k+m)! R_m (Grothendieck residues), kappa fitted at m = 0, forms =
3 random monomials + 3 "monomial of P times x_j^d" (nonzero periods), 6 forms per order, MOD p (32051 for d = 5, 32009
for d = 4), logs t7/m34_*.log:
  (1,5) m = 0..4: 6/6 each, all nonzero.   (2,4) m = 0..4: 6/6 each, all nonzero.
  (3,5) m = 0..3: 6/6 each (m = 2, 3 BELOW the socle).   (4,4) m = 0..2: 6/6 each (m = 2 below the socle: 18 < 20).
t8 (identity (ii), random F, dense random P, evaluation + rational reconstruction, 8 held-out points, ../t8out/):
  (1,3), (1,4), (2,3) orders 0..4: 4/4 each, all nonzero; (3,3), (2,4) orders 0..3: 4/4, all nonzero; complete
  intersection Y (k = 1, d = 4, deg f_i = 2) orders 0..4: 4/4, all nonzero. Negative control (drop the 1/j!): fails at
  every order >= 2 (0/4), passes at 0, 1 where 1/j! = 1.
Reading: the all-order formula I_m = kappa k!/(k+m)! R_m in every degree (MOD p evidence; derivation ARG from the
zeroth-order formula, LIT for complete intersections at m = 0 only: Villaflor Loyola, Manuscripta Math. 2021, Thm 2 covers
only pole order n/2 + 1 -- read on arXiv 1812.03964).
