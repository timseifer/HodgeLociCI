# Blind check 27: pre-registration (written before any computation)

AI-written (independent checker, Claude), unreviewed. Own code only; the cm*_*.py scripts, logs_cm*.txt and
leads/third_order/ were not opened. Tooling note: mpmath is NOT installed in this environment (and installing it was
refused), so the numerics are done in Macaulay2 1.22 over CC_p (MPACK high-precision SVD), with exact preprocessing in
plain Python (fractions, decimal). Labels: EXACT / NUMERICAL / ARG / LIT / OPEN.

Interpretations fixed now:
- psi_eps(m) for a quartic monomial m = sum_{n=0..30} (a_n + b_n z) eps^n from periods_deg4_order30.txt; psi on a quartic
  q = sum q_m psi(m) (linear in monomial coefficients, as in mx4_pipeline's Cat(2,2)).
- F_eps = sum x_i^3 - sum_{n=1..30} eps^n T_n (convention of mx_common/mx4_pipeline); compared with key "F".
- I_T = (2x2 minors of rows 1,2 of A) + (2x2 minors of rows 1,2 of B): 6 quadrics; T = their zero set (dim 3, degree 9).
  The ideal of ALL 2x2 minors of A and of B would cut {rank A <= 1} n {rank B <= 1}, generically empty in P^7 (codim 4 + 4):
  not the intended object. I also test "all 9 cofactors" only for the tangent claim 2 (cof(A)_ij * x_k).
- Claim 4: the map is cubics G (all 120, or R_3 = 120 - 64 = 56 mod J) -> C^8, G -> (psi(G x_i))_i, i.e. the 8 x 120 matrix
  psi(x_i m). Its rank 8 = surjectivity of the infinitesimal condition (h^{4,2} = dim R_1 = 8).

Outcomes and meaning:
1. Residual |det A + det B - F|/|F| at the claimed 2.8e-25 / 4.5e-30 / 6.8e-35 (within a factor ~3): CONFIRMED. Much larger:
   the matrices do not represent F_eps (everything else moot).
2. Rank of the 144 cubics cof_ij * x_k: if s112 >> floor and s113 at the arithmetic floor, with s112 tracking a power of eps,
   then "rank 112" is a fair numerical reading, though a small s112 (~eps^9) means the tangent space at the arc points is
   nearly degenerate (the family's differential nearly drops rank), and it must be stated as such. If s112 is near the
   data-accuracy level (residual of claim 1 or det accuracy), then the 112th direction might be noise: NOT CONFIRMED.
   Separately for A, B: 56 each; check whether B's rank is 56 or 53 at reasonable tolerances.
3. dim J_4 = 260 (R_4 = 70, EXACT for Fermat; numerically at F_eps). codim (I_T+J)_4: 1 if s70 (of I_T projected to R_4/J_4)
   is at the matrix-accuracy level and s69 clearly above; and psi(I_T,4) ~ noise. If psi(I_T) is O(1) relative: the class
   of T is not proportional to psi. Same with (rows A, cols B).
4. Rank 8 if the smallest of 8 singular values is well above the floor set by the series truncation (~eps^27 or so) and the
   matrix accuracy; if it scales like eps^2 it is far above noise but degenerates as eps -> 0 (expected: at eps=0 the cubic
   of D lies on two components / a non-reduced locus).
   Extra: check directly that psi(G x_i) = 0 for the 144 tangent cubics G (family tangent inside Hodge tangent).
5. ARG: judged by reading; Hodge numbers computed from the Fermat Jacobian ring (EXACT) and at F_eps numerically.
