# Pre-registration: class match along the arc (29 Nov 2026, night)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Written before the computation.

Setting. T2's sixfold arc F_eps into the divisor D (Fermat sixfold, two 3-planes P1, P2 meeting in a point). The
transported class [P1] - [P2] gives a functional psi_eps on quartics (the 330 period series, order 30, CRT data).
At eps = 1/400, 1/800, 1/1600 we have A, B with det A + det B = F_eps numerically (D-SECOND-MATRIX-FOUND-NUMERICAL).
T_eps = {rows 1,2 of A proportional} n {rows 1,2 of B proportional} (degree 9, D-TWO-DET-FAMILY-NUMBERS). At a general
two-determinant cubic codim (I_T + J)_4 = 1, so the primitive class of T spans the line killed by (I_T + J)_4.

Test (NUMERICAL, mpmath, 250 digits): r(eps) = max over an orthonormal basis q of I(T_eps)_4 of |psi_eps(q)| / |psi_eps|,
with |psi| the norm of psi on the 330 monomials. Sanity: psi_eps(J_4) at the truncation level; I(T)_4 has dimension 175
(Hilbert function 155 at 4). Controls: (rows of A, columns of B) must also give r ~ 0 (class 3h^3 - g, the negative);
a negative control: T' from rows of A and rows of a random 3 x 3 matrix (T' not in X) must give r = O(1).

Outcomes.
- r at the truncation / matrix-accuracy level (say < 1e-25 at 1/800) at all three eps, controls as expected: along the
  arc the transported class [P1] - [P2] is proportional to the primitive class of T_eps (NUMERICAL). With F_eps a sum of
  two determinants this places the arc, for eps != 0, in the Hodge locus of [T] with the same class line: the arc-wise
  content of statement (S). Still not done: the scalar/sign (lattice argument), the flat limit of T, exactness.
- r = O(1): the class carried by the arc is NOT the class of T -- would contradict the identification W_(-1) = closure of
  two-determinant cubics along this arc (or the matrices are wrong); record and re-check.
- r small but well above the noise and shrinking with eps: proportional only in the limit; record.
Nothing here concerns the Hodge conjecture; all classes involved are classes of algebraic cycles.
