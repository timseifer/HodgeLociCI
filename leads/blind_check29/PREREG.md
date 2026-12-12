# Blind check 29: preregistration

Written by Claude (AI) for Timothy Seifert before any computation in this folder. Not reviewed by a person.
Nothing here concerns a proof or disproof of the Hodge conjecture.

Allowed reading: discoveries/registry.yaml (D-PENCIL-REDUCTION-TO-W, D-PENCIL-W-ALGEBRA, O-PENCIL-REGIME,
O-THIRD-ORDER-PERIOD-FORMULA, D-POINTWISE-FORMULA) and leads/third_order/blind_check28/REPORT.md. Nothing in
leads/third_order/t6/ or leads/pencil_msolve/ is opened.

## Claim C (socle reach)

Code: c_socle.m2 (Macaulay2, own). For each F: Groebner basis of J = (all 8 partials) mod p; check vdim = 3^8 = 6561
(this certifies J is a complete intersection with finite quotient, hence X smooth mod p since p is odd) and that the
standard monomials of degree 16 are exactly one (socle). L = coefficient of that monomial in the normal form.

Tests per (F, p): (T1) 4 random (P, a, b), L(P G1^2); (T2) controls: 4 random elements sum A_i dF/dx_i of degree 16
must give L = 0; one random dense degree-16 form must give L != 0; (T3) L(x_0^2 Q) for random Q of degree 14.

F choices: F1 = sum (x_nu^4 + x_nu y_nu^3) (the claimed one); F2 = Thom-Sebastiani with a different binary quartic
x_nu c_nu(x_nu, y_nu) per nu; F3 = a coupled sparse F (psi_nu involving y_(nu+1)), if its Groebner basis finishes
within the timeout. Primes 32003 and 31991.

Outcome meanings:
- T1 nonzero in all tests and controls behave: CONFIRMED (MOD p) at that F.
- T1 zero for all random data while controls behave: claim FAILS at that F (MOD p).
- A control misbehaves: the test is void; fix the code.
- GB does not finish: NOT CHECKED at that F.

Also an attempt at a short argument (ARG/PROVED): span{P G1^2} = (I^2)_16 with I = (x, psi), J inside I, and
Gorenstein duality of R/J. If it works, the claim holds for every smooth F, and the MOD p runs are confirmations.

## Claim D (pencil sub-case tau = 0)

Code: d_pencil.m2 (Macaulay2, own system builder). w typed from the registry; check 6 w(0,n) = -eps(n) and
disc(eps) != 0 exactly. Unknowns q_1, q_2 in (R_h)_2 = S_2 (12 coefficients); equations: coefficients of the
normal forms of dw/dn_a(0, q) mod a Groebner basis of (hbar) in degree 4 (12 equations), plus L(q) = 1.
Nets: 3 random nets at p = 32003, 2 at p = 31991, plus the planted net (v0^3, random, random) at both primes.

Outcome meanings:
- random nets: GB = {1}: CONFIRMED (MOD p) no solution with q != 0 at that net (hence, for that net reduced mod p;
  transfer to characteristic 0 is ARG).
- random net with GB != {1}: the claim FAILS at that net (MOD p) unless explained by a special net.
- planted net GB != {1}: control works; GB = {1}: control fails, the builder is wrong.

Reduction to check (ARG/PROVED): with tau = 0 the t-equations vanish identically and the n-equations become
grad eps(q) = 0. Since disc(eps) != 0, over C eps is GL2-equivalent to m1^3 + m2^3; then the sub-case becomes:
is there 0 != m in (R_h)_2 with m^2 = 0 in (R_h)_4? I will test this reduced 6-unknown system as well, mod p and
exactly over QQ at one integer net. If the reduced and full systems disagree on any net, the reduction is wrong.
