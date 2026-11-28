# Pre-registration: complete second-order test at order 10 (28 Nov 2026, before running so1.py)

Claude Opus 5.5. AI-written, unreviewed. MOD p (31981). Jet: the verified 9-jet arcs/jet9_31981_s_lam2.txt.
Setting (T-space, as in blind check 20 / main_N.py): F = (c_2, ..., c_10) as a function of (T_2, ..., T_9, T_10), T_1 fixed;
J = DF at the jet (405 x 1980; rank 227; with r = F(jet) = (0, ..., 0, c_10) the rank becomes 228).
Let l_1..l_m span the left kernel of J and R = (l_i . r)_i. For d in K = ker J, the change of l_i . F along a curve
x + t d + t^2 d2 + ... is (t^2/2) Q_i(d) + O(t^3), Q_i(d) = l_i . D^2F(d, d), D^2 c_n(d, d) = Psi(Q [eps^n] (dS)^2 E).
Test: sample d in K until span{Q(d)} stabilises; ask whether R lies in that span.
Outcomes:
- R NOT in the span: no curve fixes order 10 to second order, in ANY direction. Together with the 8-variable family
  (constant obstruction mu) this is strong evidence of an order-10 obstruction for the pocket's T_1 at this jet
  (not a proof: cubic and higher terms along directions with Q(d) = 0; one prime; one 9-jet).
- R in the span: second order could fix it in some direction outside the family; the pocket is not obstructed by this
  test; next would be a family built along such a direction.
Controls: (i) D^2 F computed by the product formula must match a finite-difference second derivative on one random
direction (F(x + d) + F(x - d) - 2F(x) = D^2F(d, d) exactly when F is checked to be quadratic along the line, otherwise
compare via three-point polynomial fit); (ii) l_i . J = 0.
