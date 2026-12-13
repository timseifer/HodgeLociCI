# Local Hodge locus at a general point by the all-order period formula (13 Dec 2026, written before any run)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed. Standard (Tim, 12 Dec 2026): MOD p evidence by default.
Target: O-COMMON-ZEROS-AND-SECOND-ORDER-GAPS item (1): the type (6; 1; 1; 3) (sextic surfaces, Y1 = V(f, p),
Y2 = V(h, p), deg f = deg h = 1, deg p = 3; F = f M h + p s), where the second-order checker says SOME DIE (e_tau = 3,
quadrics with a common zero on the excess space; D-SECOND-ORDER-EXCEPTIONS (b)).

Tool. Assuming the all-order formula (t7/t8, blind check 30 pending), near F0 the Hodge locus of
delta = [Y1] + lambda [Y2] is the zero set of Pi_P(G) = sum_(j>=1) (-1)^j / j! R^delta_(j-1)(P G^j) (k = 1; P in S_2,
G in S_6; R^delta = R^(Y1) + lambda R^(Y2), residue sequences (f, M h, p, s) and (h, M f, p, s)). Restrict to a random
linear slice W complementary to T V_Z = (fM, hM, fh, p, s)_6 and truncate at order N = 3, 4, 5. Compute the local
dimension at 0 (Singular, local ordering ds) of the truncated ideal.
Outcomes, per (instance, lambda):
- local dimension 0 at every N -> near F0 the Hodge locus is V_Z as a set (non-reduced); the second-order "survivors"
  die at higher order. For (6;1;1;3): SOME DIE resolves to "all die" (MOD p, finite order).
- local dimension > 0, stable in N -> an extra branch through F0 (finite-order evidence), of that dimension; then try
  to identify it.
- not stable in N -> no conclusion; raise N.
Validation first (must pass, else stop): (6; 1; 1; 2) at lambda = 2: local dimension 0 (ALL DIE); any type at
lambda_0 = 1: local dimension e_tau (excess survives, smooth); T V_Z inside ker L for all lambda; dim ker L / T V_Z =
e_tau (= 3 for (6;1;1;3)); the order-2 part of the reduced map reproduces the package's quadric rank.

## Addendum (before running): a dimension argument may settle it without higher order
The package instance (seed 1, 32003, lambda = 2) has ONE quadric (dim K = 1) on the 3-dimensional excess space. The
Hodge locus is cut out by h^{2,0} = dim S_2 = 10 equations, so every component through F0 has codimension <= 10. If
codim V_Z > 10 then V_Z is not a component for any lambda; and if the single quadric has rank 3, the germ is
V_Z x (cone over a smooth conic) (Morse lemma with parameters), irreducible, of codimension 10. Check: codim V_Z
(T V_Z = (fM, hM, fh, p, s)_6), rank L, rank of the quadric, at two seeds and lambda in {2, -2, 5/3, 3}.
Outcomes: codim V_Z = 12 and quadric rank 3 everywhere -> settled as stated (MOD p + ARG). Quadric rank < 3 at some
lambda -> that lambda needs higher order (then use the local tool).
