# Type (6;1;1;3): what is the codimension-10 component? Scoping note (17 Dec 2026, before any new computation)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Target: the not_established field of
D-SOME-DIE-616-NOT-A-COMPONENT.

Setting. S = {F = f M h + p s = 0} a sextic surface; Y1 = V(f,p), Y1' = V(f,s), Y2 = V(h,p), Y2' = V(h,s) are plane cubics,
Y1 + Y1' = Y2 + Y2' = H. Intersection numbers (K_S = 2H, chi(O_S) = 11): H^2 = 6, H.Yi = 3, Yi^2 = -6 (adjunction,
genus 1), Y1.Y2 = 3 (the 3 points f = h = p = 0). Gram matrix of <H, Y1, Y2>: det 324.

For surfaces every Hodge class is algebraic, so the component through V_Z of the Hodge locus of [Y1] + lambda [Y2]
(lambda = r/s) is a Noether-Lefschetz component of the rank-2 lattice <H, s Y1 + r Y2> (saturated). That is
tautological; the open question is a geometric description (which curves the general member carries).

Lattice data (classes a H + t (s Y1 + r Y2), smallest degree with chi > 0; e = H.D, p_a = 1 + (D^2 + 2 H.D)/2;
"naive codim" = 2e + 1 - p_a, valid only for non-special curves with unobstructed Hilbert scheme and independent
conditions on sextics):

| lambda | class | e | D^2 | p_a | chi | naive codim |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Y1 + Y2 = V(p, fh), a (2,3) complete intersection | 6 | -6 | 4 | 2 | 9 |
| -1 | 2H + Y1 - Y2 = H + Y1 + Y2' | 12 | 6 | 16 | 2 | 9 |
| 2, 1/2 | 2H + Y1 + 2Y2 | 21 | 42 | 43 | 11 | 0 |
| -2 | 3H - Y1 + 2Y2 | 21 | 30 | 37 | 5 | 6 |
| 3 | 2H + Y1 + 3Y2 | 24 | 30 | 40 | 2 | 9 |

Consistency: at lambda = 1 the naive count 9 for sextics containing a (2,3) complete intersection agrees with the
registry (smooth of codimension 9, kernel (p, s, fh, M)_6). For lambda != 1 the smallest effective classes have large
degree and genus, and the naive counts (9, 0, 6, 9) do not give 10; the naive formula is unreliable there (e.g. a
degree-12 genus-16 curve lies on at least two quartics). So no low-degree curve family is an evident explanation:
the component looks like a 'general' Noether-Lefschetz component (codimension h^{2,0} = 10) of the lattice
<H, s Y1 + r Y2>, different for each lambda.

Possible next tests (not run; each needs a pre-registration):
1. Picard rank 2 at a general point of the component (e.g. by point counts over F_q of an explicit member and the
   Weil conjectures / van Luijk's method): would confirm 'general NL component of Lambda_lambda'.
2. For lambda = -1: construct curves of class H + Y1 + Y2' (degree 12, genus 16) on nearby sextics (linkage on a pencil of
   quartics) and compare the tangent space of that family with the cone over the conic.
Both are open-ended; not started.
