# Blind check 30: pre-registration (written 13 Dec 2026, before any computation)

Claude (AI) for Timothy Seifert. Not reviewed by a person. Nothing here is a proof or disproof of the Hodge conjecture.
Read before writing this: leads/third_order/t7/PREREG.md (claims), leads/third_order/blind_check28/REPORT.md,
leads/blind_check29/REPORT.md, the three registry entries, M2/HodgeLociCI/FermatDoc.m2. Nothing in t7/*.m2, t7/*.log,
t8_*, t8out/ is opened or run. Residue code is new (Macaulay2), not residueFunctional / grothendieckResidue.

Labels: EXACT / MOD p / NUMERICAL / PROVED (AI, unreviewed) / ARG / LIT / OPEN.

## Residue code (own)
Res[Q/g] for a homogeneous regular sequence g of n forms in n variables: 0 unless deg Q = sigma = sum deg g_i - n;
otherwise prod(deg g_i) * c(Q)/c(det Jac g), c = coefficient of the unique standard monomial of degree sigma in the
normal form modulo a GRevLex Groebner basis. Built-in asserts: dim 0, vdim = prod deg, one standard monomial in degree
sigma, c(Jac) != 0. Sanity: Res[x^(a-1)/x^a] = 1 type cases, transformation law on random data, Res[Jac/g] = vdim.
Sequence order (phi_0, psi_0, phi_1, psi_1, ...), the same on both sides of every identity.
Second, independent path at the Fermat point: the sequences are block-diagonal in the variable pairs (x_2nu, x_2nu+1),
so Res factorises into binary residues; cross-check factorised vs full n-variable code where both run.

## Claim 1 (MOD p at the Fermat point)
Rings fermatRing(d, 2k, p), p = 1 mod 2d, primes different from t7 where possible. I_m(f) = fermatPeriodGD(P, f, k+1+m).
kappa fitted at m = 0 on one form, checked on the others. Forms per order: (i) monomials x^r prod x_j^d with x^r
complementary to a monomial of P (nonzero periods), (ii) random linear combinations of (i) and of random monomials,
(iii) random sparse monomials, (iv) below the socle: monomials with all exponents <= d-2 (Fermat Jacobian-ring basis;
I_m = 0 there for m >= 1, so R_m must vanish). Cases: (2,4) m <= 3 (4 if cheap), (3,5) m <= 3, (4,4) m <= 2,
(1,5) m <= 4 if cheap. Negative controls: weights prod a! -> 1; constant k!/(k+m)! -> 1/m!.
Expectation (ARG, before computing): at Fermat the claim should reduce, via factorisation over pairs, to B1 for one
pair (n = 2) plus the Griffiths-Dwork rule; I will try to write that out (PROVED (AI, unreviewed) if every step holds).
Outcomes: agreement -> CONFIRMED (MOD p); disagreement on (iv) only -> the claim fails below the socle at Fermat;
disagreement elsewhere -> bug hunt before any verdict.

## Claim 2 (MOD p at random F)
Linear cases: phi_nu = x_nu, psi_nu random dense of degree d-1 in all variables, a_nu random linear, b_nu random of
degree d-1. LHS: Taylor coefficients of r(e) by linear algebra in degree t over ZZ/p[e]/(e^(M+1)) (the quotient of
S_t (x) A by the span of e^s x^mu (g_i + e h_i) is free of rank 1 over A; solve [P] = alpha(e) [Jac_e];
r = prod deg * alpha). This does not use Lemma E. RHS: sum_j (-1)^j/j! R_j(P D^j), D = F_e - F, with the own residue
code. Cases: (1,3), (1,4), (2,3) through e^4; (2,4), (3,3) through e^3 if time; complete intersection k = 1, d = 4,
deg phi = 2 through e^4. Dense random P. Negative control: drop 1/j!. Also try a proof generalising check 28's B2.

## Claim 3 (ARG review + literature)
Check: Artinian/socle degree of S/K, generator degrees of K^j/K^(j+1), (K^m)_(t+md) = S_t (K_d)^m, polarisation
(char 0 / p > m), the expansion coefficient binom(-(k+1), j) * k!/(k+j)! = (-1)^j / j!, the induction, and list every
gap. Web search on higher pole-order periods of complete-intersection cycles.
